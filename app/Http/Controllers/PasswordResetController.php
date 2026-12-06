<?php

namespace App\Http\Controllers;

use Illuminate\Auth\Events\PasswordReset;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Password;
use Illuminate\Support\Str;
use Illuminate\Validation\Rules\Password as PasswordRule;
use Throwable;

class PasswordResetController extends Controller
{
    public function showLinkRequestForm()
    {
        return view('auth.forgot-password');
    }

    public function sendResetLinkEmail(Request $request)
    {
        $request->merge(['email' => strtolower(trim((string) $request->input('email')))]);
        $request->validate(['email' => ['required', 'email', 'max:255']]);

        try {
            $status = Password::sendResetLink($request->only('email'));
        } catch (Throwable $exception) {
            Log::error('Failed to send password reset link email.', [
                'exception' => $exception::class,
                'message' => $exception->getMessage(),
            ]);

            return back()->withErrors([
                'email' => 'Gagal mengirim email reset password. Periksa konfigurasi SMTP di .env lalu coba lagi.',
            ])->onlyInput('email');
        }

        if ($status === Password::RESET_LINK_SENT) {
            $message = app()->isLocal() && config('mail.default') === 'log' && ! app()->runningUnitTests()
                ? 'Tautan reset password dibuat, tetapi karena MAIL_MAILER=log email belum masuk ke inbox dan ditulis ke storage/logs/laravel.log.'
                : 'Tautan reset password telah dikirim ke email Anda.';

            return back()->with('status', $message);
        }

        return back()->withErrors([
            'email' => $status === Password::RESET_THROTTLED
                ? 'Mohon tunggu sebelum meminta tautan reset baru.'
                : 'Kami tidak menemukan akun dengan email tersebut.',
        ])->onlyInput('email');
    }

    public function showResetForm(Request $request, string $token)
    {
        return view('auth.reset-password', [
            'token' => $token,
            'email' => $request->query('email', ''),
        ]);
    }

    public function reset(Request $request)
    {
        $request->merge(['email' => strtolower(trim((string) $request->input('email')))]);

        $credentials = $request->validate([
            'token' => ['required', 'string'],
            'email' => ['required', 'email', 'max:255'],
            'password' => ['required', 'confirmed', 'string', PasswordRule::min(8)->letters()->numbers()],
        ], [
            'password.confirmed' => 'Konfirmasi password tidak cocok.',
            'password.min' => 'Password minimal 8 karakter.',
            'password.letters' => 'Password harus mengandung huruf.',
            'password.numbers' => 'Password harus mengandung angka.',
        ]);

        $status = Password::reset(
            $credentials,
            function ($user, string $password): void {
                $user->forceFill([
                    'password' => Hash::make($password),
                    'has_password' => true,
                    'remember_token' => Str::random(60),
                ])->save();

                event(new PasswordReset($user));
            },
        );

        if ($status === Password::PASSWORD_RESET) {
            if ($request->user()?->role === 'user') {
                return redirect()->route('profile.show')->with('success', 'Password berhasil diubah.');
            }

            return redirect()->route('login')->with('success', 'Password berhasil diubah. Silakan masuk dengan password baru.');
        }

        return back()->withErrors([
            'email' => $status === Password::INVALID_TOKEN
                ? 'Tautan reset tidak valid atau sudah kedaluwarsa. Minta tautan baru.'
                : 'Kami tidak menemukan akun dengan email tersebut.',
        ])->withInput($request->only('email'));
    }
}
