<?php

namespace App\Http\Controllers;

use App\Models\User;
use GuzzleHttp\Client;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Cookie;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Str;
use Illuminate\Validation\Rules\Password;
use Laravel\Socialite\Facades\Socialite;
use Throwable;

class AuthController extends Controller
{
    public function showLogin()
    {
        return view('auth.login');
    }

    public function showRegister()
    {
        return view('auth.register');
    }

    public function register(Request $request)
    {
        $request->merge([
            'email' => is_string($request->input('email'))
                ? strtolower(trim($request->input('email')))
                : $request->input('email'),
        ]);

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|max:255|unique:users,email',
            'password' => ['required', 'string', Password::min(8)->letters()->numbers()],
            'password_confirmation' => ['required', 'same:password'],
            'terms' => 'accepted',
        ], [
            'name.required' => 'Nama wajib diisi.',
            'email.required' => 'Email wajib diisi.',
            'email.email' => 'Format email tidak valid.',
            'email.unique' => 'Email sudah terdaftar. Silakan gunakan email lain.',
            'password.required' => 'Password wajib diisi.',
            'password.min' => 'Password minimal 8 karakter.',
            'password.letters' => 'Password harus mengandung huruf.',
            'password.numbers' => 'Password harus mengandung angka.',
            'password_confirmation.required' => 'Konfirmasi password wajib diisi.',
            'password_confirmation.same' => 'Konfirmasi password tidak cocok.',
            'terms.accepted' => 'Kamu harus menyetujui Syarat & Ketentuan dan Kebijakan Privasi.',
        ]);

        User::create([
            'name' => $validated['name'],
            'email' => $validated['email'],
            'password' => Hash::make($validated['password']),
            'role' => 'user',
        ]);

        return redirect()
            ->route('login')
            ->with('success', 'Akun berhasil dibuat! Silakan masuk menggunakan akunmu.');
    }

    public function login(Request $request)
    {
        $request->merge([ 
            'email' => is_string($request->input('email'))
                ? strtolower(trim($request->input('email')))
                : $request->input('email'),
        ]);

        $credentials = $request->validate([
            'email' => 'required|email',
            'password' => 'required|string',
        ]);

        if (Auth::attempt($credentials)) {
            $request->session()->regenerate();
            return $this->redirectForRole(Auth::user(), $request);
        }

        return back()->withErrors([
            'email' => 'Email atau password yang kamu masukkan salah.',
        ])->onlyInput('email');
    }

    public function logout(Request $request)
    {
        Auth::logout();

        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect()->route('login');
    }

    public function redirectToProvider(Request $request, string $provider)
    {
        abort_unless($provider === 'google', 404);

        if (! $this->providerIsConfigured($provider)) {
            return redirect()->route('login')->withErrors([
                'oauth' => 'Login ' . ucfirst($provider) . ' belum dikonfigurasi. Silakan hubungi admin.',
            ]);
        }

        try {
            $state = Str::random(40);
            Cache::put("oauth_state:{$state}", true, now()->addMinutes(5));

            $redirect = Socialite::driver($provider)
                ->stateless()
                ->with(['state' => $state])
                ->redirect();

            $callbackIsSecure = parse_url((string) config("services.{$provider}.redirect"), PHP_URL_SCHEME) === 'https';

            return $redirect->withCookie(cookie(
                'google_oauth_state',
                $state,
                5,
                '/',
                null,
                $callbackIsSecure,
                true,
                false,
                'lax'
            ));
        } catch (Throwable $exception) {
            Log::warning('OAuth redirect could not be started.', [
                'provider' => $provider,
                'exception' => $exception::class,
            ]);

            return redirect()->route('login')->withErrors([
                'oauth' => 'Login ' . ucfirst($provider) . ' gagal dimulai. Silakan coba lagi.',
            ]);
        }
    }

    public function handleProviderCallback(Request $request, string $provider)
    {
        abort_unless($provider === 'google', 404);

        if ($request->filled('error')) {
            return $this->oauthFailureRedirect('Login ' . ucfirst($provider) . ' dibatalkan atau tidak disetujui.');
        }

        $expectedState = $request->cookie('google_oauth_state');
        $receivedState = $request->query('state');
        $cacheStateValid = is_string($receivedState)
            && $receivedState !== ''
            && Cache::pull("oauth_state:{$receivedState}") === true;
        $cookieStateValid = is_string($expectedState)
            && is_string($receivedState)
            && hash_equals($expectedState, $receivedState);

        if (! $cacheStateValid && ! $cookieStateValid) {
            Log::warning('OAuth callback state validation failed.', [
                'provider' => $provider,
            ]);

            return $this->oauthFailureRedirect('Login ' . ucfirst($provider) . ' gagal. Silakan coba lagi.');
        }

        try {
            $driver = Socialite::driver($provider)->stateless();
            if (method_exists($driver, 'setHttpClient')) {
                $httpClientOptions = [
                    'connect_timeout' => 10,
                    'timeout' => 15,
                ];
                if (($caBundle = $this->resolveCaBundlePath()) !== null) {
                    $httpClientOptions['verify'] = $caBundle;
                }
                $driver->setHttpClient(new Client($httpClientOptions));
            }
            $providerUser = $driver->user();
            $raw = $providerUser->getRaw();
            $emailVerified = filter_var(
                $raw['email_verified'] ?? $raw['verified_email'] ?? false,
                FILTER_VALIDATE_BOOLEAN
            );
            $email = strtolower(trim((string) $providerUser->getEmail()));

            if (! $emailVerified || ! filter_var($email, FILTER_VALIDATE_EMAIL) || ! $providerUser->getId()) {
                return $this->oauthFailureRedirect('Penyedia tidak memberikan identitas email terverifikasi yang diperlukan.');
            }

            $user = User::where('email', $email)->first();

            $hasProviderColumns = Schema::hasColumns('users', ['auth_provider', 'has_password']);

            if (! $user) {
                $name = trim(strip_tags((string) $providerUser->getName()));
                if ($name === '') {
                    $name = Str::before($email, '@');
                }

                try {
                    $attributes = [
                        'name' => Str::limit($name, 255, ''),
                        'email' => $email,
                        'password' => Hash::make(Str::random(64)),
                        'role' => 'user',
                    ];
                    if ($hasProviderColumns) {
                        $attributes['auth_provider'] = $provider;
                        $attributes['has_password'] = false;
                    }

                    $user = User::create($attributes);
                    $user->forceFill(['email_verified_at' => now()])->save();
                } catch (QueryException $exception) {
                    $user = User::where('email', $email)->first();

                    if (! $user) {
                        throw $exception;
                    }
                }
            }

            if (! in_array($user->role, ['user', 'admin'], true)) {
                return $this->oauthFailureRedirect('Akun tidak memiliki akses ke sistem.');
            }

            $updates = [];
            if (! $user->email_verified_at) {
                $updates['email_verified_at'] = now();
            }
            if ($hasProviderColumns && empty($user->auth_provider)) {
                $updates['auth_provider'] = $provider;
            }
            if ($updates !== []) {
                $user->forceFill($updates)->save();
            }

            Auth::login($user);
            $request->session()->regenerate();

            return $this->redirectForRole($user, $request)
                ->withCookie(Cookie::forget('google_oauth_state', '/'));
        } catch (Throwable $exception) {
            Log::warning('OAuth callback could not be completed.', [
                'provider' => $provider,
                'exception' => $exception::class,
                'message' => $exception->getMessage(),
            ]);

            return $this->oauthFailureRedirect('Login ' . ucfirst($provider) . ' gagal. Silakan coba lagi.');
        }
    }

    private function oauthFailureRedirect(string $message)
    {
        return redirect()->route('login')
            ->withErrors(['oauth' => $message])
            ->withCookie(Cookie::forget('google_oauth_state', '/'));
    }

    private function resolveCaBundlePath(): ?string
    {
        foreach ([ini_get('curl.cainfo'), ini_get('openssl.cafile')] as $configured) {
            if (is_string($configured) && $configured !== '' && is_file($configured)) {
                return null;
            }
        }

        $phpDir = dirname(PHP_BINARY);
        $userProfile = getenv('USERPROFILE') ?: null;

        $candidates = array_filter([
            getenv('SSL_CERT_FILE') ?: null,
            getenv('CURL_CA_BUNDLE') ?: null,
            $phpDir . DIRECTORY_SEPARATOR . 'extras' . DIRECTORY_SEPARATOR . 'ssl' . DIRECTORY_SEPARATOR . 'cacert.pem',
            $phpDir . DIRECTORY_SEPARATOR . 'cacert.pem',
            dirname($phpDir) . DIRECTORY_SEPARATOR . 'apache' . DIRECTORY_SEPARATOR . 'bin' . DIRECTORY_SEPARATOR . 'curl-ca-bundle.crt',
            dirname($phpDir, 2) . DIRECTORY_SEPARATOR . 'etc' . DIRECTORY_SEPARATOR . 'ssl' . DIRECTORY_SEPARATOR . 'cacert.pem',
            'C:\\laragon\\etc\\ssl\\cacert.pem',
            'D:\\laragon\\etc\\ssl\\cacert.pem',
            'C:\\xampp\\apache\\bin\\curl-ca-bundle.crt',
            'C:\\xampp\\perl\\vendor\\lib\\Mozilla\\CA\\cacert.pem',
            $userProfile ? $userProfile . '\\.config\\herd\\bin\\cacert.pem' : null,
            'C:\\Program Files\\Git\\mingw64\\etc\\ssl\\certs\\ca-bundle.crt',
            'C:\\Program Files\\Git\\usr\\ssl\\certs\\ca-bundle.crt',
            'C:\\Program Files (x86)\\Git\\usr\\ssl\\certs\\ca-bundle.crt',
        ]);

        foreach ($candidates as $path) {
            if (is_file($path) && is_readable($path)) {
                return $path;
            }
        }

        return null;
    }

    private function providerIsConfigured(string $provider): bool
    {
        return filled(config("services.{$provider}.client_id"))
            && filled(config("services.{$provider}.client_secret"))
            && filled(config("services.{$provider}.redirect"));
    }

    private function redirectForRole(User $user, Request $request)
    {
        if ($user->role === 'admin') {
            return redirect()->route('admin.dashboard');
        }

        if ($user->role === 'user') {
            $request->session()->forget('url.intended');

            return redirect()->route('user.dashboard');
        }

        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect()->route('login')->withErrors([
            'oauth' => 'Akun tidak memiliki akses ke sistem.',
        ]);
    }
}
