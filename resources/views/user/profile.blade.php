<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="color-scheme" content="light dark">
    <title>Profile | DenpasarTrip</title>
    @include('partials.head-fonts')
    <link rel="preconnect" href="https://cdnjs.cloudflare.com" crossorigin>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    @vite(['resources/css/app.css', 'resources/js/app.js', 'resources/js/profile.js'])
</head>
<body class="[min-height:100vh] [margin:0] [color:#142230] dark:[color:#F5F2EB] [background:#F7F3EC] dark:[background:#14211F] [font-family:var(--font-sans,_Arial,_sans-serif)] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!">
    @include('user.partials.navbar', ['activePage' => 'profile'])

    <main>
        <section class="[position:relative] [min-height:290px] [display:flex] [align-items:flex-end] [box-sizing:border-box] [overflow:hidden] [padding:32px_24px_38px] [background:#F7F3EC] dark:[background:#14211F] before:[position:absolute] before:[z-index:1] before:[inset:0] before:[background:linear-gradient(90deg,_rgba(247,243,236,.46),_rgba(247,243,236,.04)_76%),linear-gradient(0deg,_#F7F3EC_0%,_rgba(247,243,236,.68)_17%,_rgba(247,243,236,0)_60%)] dark:before:[background:linear-gradient(90deg,_rgba(12,24,22,.74),_rgba(12,24,22,.28)_76%),linear-gradient(0deg,_#14211F_0%,_rgba(20,33,31,.82)_22%,_rgba(20,33,31,0)_65%)] before:[content:""] before:[pointer-events:none] max-[760px]:[min-height:310px] max-[760px]:[padding:30px_20px_38px] max-[480px]:[min-height:350px] max-[480px]:[padding-inline:14px] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!" aria-labelledby="profile-name">
            <img class="[position:absolute] [inset:0] [width:100%] [height:100%] [object-fit:cover] [object-position:center_45%] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!" src="{{ asset('images/explore.png') }}" alt="" aria-hidden="true" fetchpriority="high">
            <div class="relative z-[2] mx-auto flex w-[min(100%,_1120px)] items-center justify-between gap-6 max-[760px]:flex-wrap max-[760px]:items-end max-[760px]:gap-4 max-[480px]:items-center motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!">
                <div class="[display:flex] [align-items:center] [gap:16px] [min-width:0] max-[480px]:[gap:10px] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!">
                    <div class="[width:88px] [height:88px] [flex:none] [display:grid] [place-items:center] [border:3px_solid_#fff] dark:[border-color:rgba(255,255,255,.22)] [border-radius:50%] [background:#C66A4A] [box-shadow:0_2px_12px_rgba(20,34,48,.14)] [color:#fff] [font-size:27px] [font-weight:700] max-[760px]:[width:68px] max-[760px]:[height:68px] max-[760px]:[font-size:22px] max-[480px]:[width:60px] max-[480px]:[height:60px] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!" aria-label="Avatar {{ $user->name }}">
                        {{ collect(explode(' ', trim($user->name)))->filter()->take(2)->map(fn ($part) => mb_strtoupper(mb_substr($part, 0, 1)))->implode('') }}
                    </div>
                    <div class="[min-width:0] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!">
                        <h1 id="profile-name" class="[margin:0_0_3px] [color:#142230] dark:[color:#F5F2EB] [font-family:var(--font-display,_Georgia,_serif)] [font-size:clamp(24px,3vw,34px)] [font-weight:700] [line-height:1.08] [letter-spacing:-.025em]">{{ $user->name }}</h1>
                        <p class="[max-width:100%] [margin:0] [overflow-wrap:anywhere] [color:#293640] dark:[color:#E6EAE7] [font-size:13px] [font-weight:600] [text-decoration:underline] [text-underline-offset:3px] max-[480px]:[font-size:11px]">{{ $user->email }}</p>
                        <p class="[margin:7px_0_0] [color:#50595F] dark:[color:#F1F1EC] [font-family:var(--font-display,_Georgia,_serif)] [font-size:11px] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!">Bergabung Sejak {{ $user->created_at?->locale('id')->translatedFormat('j F Y') ?? '—' }}</p>
                    </div>
                </div>

                <div class="[display:flex] [min-width:180px] [padding:12px_4px] [border:1px_solid_rgba(255,255,255,.72)] dark:[border-color:rgba(255,255,255,.1)] [border-radius:15px] [background:rgba(255,255,255,.70)] dark:[background:rgba(20,36,33,.78)] [backdrop-filter:blur(18px)] [box-shadow:0_10px_28px_rgba(27,42,49,.12),inset_0_1px_0_rgba(255,255,255,.82)] dark:[box-shadow:0_12px_28px_rgba(0,0,0,.3)] max-[760px]:[margin-left:auto] max-[480px]:[width:100%] max-[480px]:[justify-content:center] max-[480px]:[margin:0]" aria-label="Statistik akun">
                    <div class="[min-width:82px] [display:grid] [justify-items:center] [gap:3px] [padding:0_14px] [.profile-stat_&]:[border-left:1px_solid_#E3DED8] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!">
                        <i class="fa-solid fa-star [color:#D9AE00] [font-size:18px]" aria-hidden="true"></i>
                        <strong class="[color:#142230] dark:[color:#F5F2EB] [font-size:22px] [line-height:1.1]">{{ $user->reviews_count }}</strong>
                        <span class="[color:#687078] dark:[color:#C5CBC8] [font-size:11px]">Ulasan</span>
                    </div>
                    <div class="[min-width:82px] [display:grid] [justify-items:center] [gap:3px] [padding:0_14px] [.profile-stat_&]:[border-left:1px_solid_#E3DED8] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!">
                        <i class="fa-regular fa-map [color:#173A36] dark:[color:#E4ECE8] [font-size:18px]" aria-hidden="true"></i>
                        <strong class="[color:#142230] dark:[color:#F5F2EB] [font-size:22px] [line-height:1.1]">{{ $user->trips_count }}</strong>
                        <span class="[color:#687078] dark:[color:#C5CBC8] [font-size:11px]">Trip Dibuat</span>
                    </div>
                </div>
            </div>
        </section>

        <div class="mx-auto w-[min(calc(100%_-_40px),_1120px)] pb-[42px] pt-[5px] max-[1023px]:w-[calc(100%_-_32px)] max-[480px]:w-[calc(100%_-_20px)] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!">
            @if (session('success'))
                <p class="mb-3.5 rounded-xl border border-[#B7D7C6] bg-[#EEF7F0] px-3.5 py-2.5 text-[13px] text-[#18523E] dark:border-[#365C48] dark:bg-[#1A3228] dark:text-[#B9E0C4]" role="status">{{ session('success') }}</p>
            @endif
            @if ($errors->any())
                <div class="mb-3.5 rounded-xl border border-[#E4B9AF] bg-[#FFF1ED] px-3.5 py-2.5 text-[13px] text-[#8C3426] dark:border-[#713F35] dark:bg-[#3A2825] dark:text-[#F2B7A5]" role="alert">
                    <p>{{ $errors->first('reset_password') ?: 'Profil belum dapat disimpan. Periksa kembali informasi yang dimasukkan.' }}</p>
                </div>
            @endif

            <div class="grid grid-cols-[minmax(280px,_.75fr)_minmax(0,_1.25fr)] items-stretch gap-7 max-[860px]:grid-cols-1 max-[860px]:gap-4 motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!">
                <section class="[min-width:0] [padding:18px_20px] [border-radius:15px] [border:1px_solid_rgba(255,255,255,.78)] [background:linear-gradient(145deg,rgba(255,255,255,.84),rgba(255,252,248,.68))] [box-shadow:0_12px_30px_rgba(31,45,54,.07),inset_0_1px_0_rgba(255,255,255,.92)] [backdrop-filter:blur(16px)] dark:[border-color:rgba(255,255,255,.08)] dark:[background:linear-gradient(145deg,rgba(24,42,39,.84),rgba(15,28,26,.78))] dark:[box-shadow:0_18px_42px_rgba(0,0,0,.32)] max-[480px]:[padding:16px_14px] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!" aria-labelledby="profile-information-title">
                    <div class="[display:flex] [align-items:center] [gap:10px] [margin-bottom:15px] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!">
                        <span class="[width:34px] [height:34px] [flex:none] [display:grid] [place-items:center] [border-radius:8px] [background:#E9E9E8] dark:[background:rgba(255,255,255,.08)] [color:#202729] dark:[color:#D5EDE4] [font-size:15px] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!"><i class="fa-solid fa-user motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!" aria-hidden="true"></i></span>
                        <div>
                            <h2 class="[margin:0] [color:#142230] dark:[color:#F5F2EB] [font-size:15px] [font-weight:700] [line-height:1.25]" id="profile-information-title">Informasi Profil</h2>
                            <p class="[margin:2px_0_0] [color:#70777A] dark:[color:#BFC8C3] [font-size:11px]">Kelola informasi akun Anda di sini.</p>
                        </div>
                    </div>

                    @if ($user->isGoogleAccount())
                        <div class="mb-3.5 flex items-start gap-2.5 rounded-xl border border-[#1C6A61]/25 bg-[#EAF4F1]/75 px-3 py-2.5 text-[#123B35] dark:border-[#7AC0AC]/25 dark:bg-[#194E43]/40 dark:text-[#D5EDE4]" data-google-auth-notice>
                            <span class="mt-0.5 grid size-6 shrink-0 place-items-center rounded-full bg-white text-xs text-[#123B35] shadow-xs dark:bg-white/10 dark:text-[#9AC7B8]" aria-hidden="true">
                                <i class="fa-brands fa-google"></i>
                            </span>
                            <div class="min-w-0 flex-1">
                                <p class="m-0 text-[11px] font-bold leading-tight">Login menggunakan Google</p>
                                <p class="mb-0 mt-0.5 text-[10px] leading-relaxed text-[#4C5C59] dark:text-[#BFC8C3]">
                                    @if ($user->hasPassword())
                                        Akun Anda terhubung dengan Google dan sudah memiliki password.
                                    @else
                                        Anda masuk menggunakan akun Google dan belum memiliki password. Atur password jika ingin juga login menggunakan email &amp; password.
                                    @endif
                                </p>
                            </div>
                        </div>
                    @endif

                    <form class="[display:grid] [gap:12px]" id="profile-update-form" method="POST" action="{{ route('profile.update') }}" data-profile-form>
                        @csrf
                        @method('PUT')

                        <label class="[display:grid] [gap:5px] [color:#293640] dark:[color:#E7ECE9] [font-size:11px] [font-weight:700]">
                            <span>Nama Lengkap</span>
                            <input class="min-h-[40px] w-full rounded-xl border border-[#C0B19F]/60 bg-white/60 px-3 py-2 text-[13px] font-medium text-[#142230] outline-none transition focus:border-[#1C6A61] focus:ring-2 focus:ring-[#1C6A61]/15 read-only:pointer-events-none read-only:cursor-default aria-invalid:border-[#C94C3B] dark:border-white/12 dark:bg-white/[.06] dark:text-[#F5F2EB] dark:focus:border-[#7AC0AC] dark:focus:ring-[#7AC0AC]/20" type="text" name="name" value="{{ old('name', $user->name) }}" data-saved-value="{{ $user->name }}" maxlength="255" readonly tabindex="-1" required autocomplete="name" @error('name') aria-invalid="true" @enderror>
                            @error('name') <small class="[color:#A53227] dark:[color:#FF9C8F] [font-size:11px]">{{ $message }}</small> @enderror
                        </label>

                        <label class="[display:grid] [gap:5px] [color:#293640] dark:[color:#E7ECE9] [font-size:11px] [font-weight:700]">
                            <span>Email</span>
                            <input class="min-h-[40px] w-full rounded-xl border border-[#C0B19F]/60 bg-white/60 px-3 py-2 text-[13px] font-medium text-[#142230] outline-none transition focus:border-[#1C6A61] focus:ring-2 focus:ring-[#1C6A61]/15 read-only:pointer-events-none read-only:cursor-default aria-invalid:border-[#C94C3B] dark:border-white/12 dark:bg-white/[.06] dark:text-[#F5F2EB] dark:focus:border-[#7AC0AC] dark:focus:ring-[#7AC0AC]/20" type="email" name="email" value="{{ old('email', $user->email) }}" data-saved-value="{{ $user->email }}" maxlength="255" readonly tabindex="-1" required autocomplete="email" @error('email') aria-invalid="true" @enderror>
                            @error('email') <small class="[color:#A53227] dark:[color:#FF9C8F] [font-size:11px]">{{ $message }}</small> @enderror
                        </label>

                        <div class="grid gap-[5px] text-[11px] font-bold text-[#293640] dark:text-[#E7ECE9]" data-password-display>
                            <span>Password</span>
                            @if ($user->hasPassword())
                                <input class="min-h-[40px] w-full rounded-xl border border-[#C0B19F]/60 bg-white/60 px-3 py-2 text-[13px] text-[#687078] outline-none dark:border-white/12 dark:bg-white/[.06] dark:text-[#C5CBC8]" type="password" value="••••••••••••" readonly aria-label="Password tersimpan dalam bentuk tersembunyi">
                            @else
                                <div class="flex items-center gap-2">
                                    <input class="min-h-[40px] w-full rounded-xl border border-[#C0B19F]/60 bg-white/60 px-3 py-2 text-[12px] font-medium text-[#687078] outline-none dark:border-white/12 dark:bg-white/[.06] dark:text-[#BFC8C3]" type="text" value="Belum diatur (Login dengan Google)" readonly aria-label="Password belum diatur">
                                    <button type="button" class="inline-flex min-h-[40px] shrink-0 items-center justify-center rounded-xl border border-[#1C6A61]/35 bg-[#EAF4F1] px-3 text-[11px] font-bold text-[#123B35] transition hover:bg-[#dceee8] active:scale-[.98] dark:border-[#7AC0AC]/25 dark:bg-[#194E43]/55 dark:text-[#9AC7B8] dark:hover:bg-[#194E43]/80" data-profile-set-password>Atur Password</button>
                                </div>
                            @endif
                        </div>

                        <div class="[gap:10px]" data-password-fields hidden>
                            @if ($user->hasPassword())
                                <label class="[display:grid] [gap:5px] [color:#293640] dark:[color:#E7ECE9] [font-size:11px] [font-weight:700]">
                                    <span>Password Saat Ini</span>
                                    <input class="min-h-[40px] w-full rounded-xl border border-[#C0B19F]/60 bg-white/60 px-3 py-2 text-[13px] text-[#142230] outline-none transition placeholder:text-[#858B8E] focus:border-[#1C6A61] focus:ring-2 focus:ring-[#1C6A61]/15 aria-invalid:border-[#C94C3B] dark:border-white/12 dark:bg-white/[.06] dark:text-[#F5F2EB] dark:placeholder:text-[#8E9B96] dark:focus:border-[#7AC0AC] dark:focus:ring-[#7AC0AC]/20" type="password" name="current_password" autocomplete="current-password" placeholder="Diperlukan jika mengganti password" @error('current_password') aria-invalid="true" @enderror>
                                    @error('current_password') <small class="[color:#A53227] dark:[color:#FF9C8F] [font-size:11px]">{{ $message }}</small> @enderror
                                </label>
                            @endif
                            <label class="[display:grid] [gap:5px] [color:#293640] dark:[color:#E7ECE9] [font-size:11px] [font-weight:700]">
                                <span>{{ $user->hasPassword() ? 'Password Baru' : 'Atur Password Baru' }}</span>
                                <input class="min-h-[40px] w-full rounded-xl border border-[#C0B19F]/60 bg-white/60 px-3 py-2 text-[13px] text-[#142230] outline-none transition placeholder:text-[#858B8E] focus:border-[#1C6A61] focus:ring-2 focus:ring-[#1C6A61]/15 aria-invalid:border-[#C94C3B] dark:border-white/12 dark:bg-white/[.06] dark:text-[#F5F2EB] dark:placeholder:text-[#8E9B96] dark:focus:border-[#7AC0AC] dark:focus:ring-[#7AC0AC]/20" type="password" name="new_password" autocomplete="new-password" placeholder="{{ $user->hasPassword() ? 'Kosongkan jika tidak ingin mengganti password' : 'Minimal 8 karakter (huruf & angka)' }}" @error('new_password') aria-invalid="true" @enderror>
                                @error('new_password') <small class="[color:#A53227] dark:[color:#FF9C8F] [font-size:11px]">{{ $message }}</small> @enderror
                            </label>
                            <label class="[display:grid] [gap:5px] [color:#293640] dark:[color:#E7ECE9] [font-size:11px] [font-weight:700]">
                                <span>Konfirmasi Password Baru</span>
                                <input class="min-h-[40px] w-full rounded-xl border border-[#C0B19F]/60 bg-white/60 px-3 py-2 text-[13px] text-[#142230] outline-none transition placeholder:text-[#858B8E] focus:border-[#1C6A61] focus:ring-2 focus:ring-[#1C6A61]/15 aria-invalid:border-[#C94C3B] dark:border-white/12 dark:bg-white/[.06] dark:text-[#F5F2EB] dark:placeholder:text-[#8E9B96] dark:focus:border-[#7AC0AC] dark:focus:ring-[#7AC0AC]/20" type="password" name="new_password_confirmation" autocomplete="new-password" placeholder="Ulangi password baru" @error('new_password_confirmation') aria-invalid="true" @enderror>
                                @error('new_password_confirmation') <small class="[color:#A53227] dark:[color:#FF9C8F] [font-size:11px]">{{ $message }}</small> @enderror
                            </label>
                        </div>

                        <p class="[margin:-3px_0_0] [color:#687078] dark:[color:#C5CBC8] [font-size:10px]" data-password-note hidden>{{ $user->hasPassword() ? 'Kosongkan password baru jika tidak ingin menggantinya.' : 'Minimal 8 karakter dengan kombinasi huruf dan angka. Kosongkan jika hanya ingin mengubah nama atau email.' }}</p>
                    </form>

                    @if ($user->hasPassword())
                        <div class="mt-3 flex flex-wrap items-center justify-between gap-2 rounded-xl border border-[#C0B19F]/40 bg-white/40 px-3 py-2.5 dark:border-white/10 dark:bg-white/[.04]">
                            <div class="min-w-0">
                                <p class="m-0 text-[11px] font-bold text-[#293640] dark:text-[#E7ECE9]">Reset Password via Email</p>
                                <p class="m-0 text-[10px] text-[#687078] dark:text-[#BFC8C3]">Kirim tautan reset password ke email akun Anda.</p>
                            </div>
                            <form method="POST" action="{{ route('profile.password.reset-link') }}">
                                @csrf
                                <button type="submit" class="inline-flex min-h-8 items-center justify-center gap-1.5 rounded-lg border border-[#1C6A61]/30 bg-white/75 px-3 text-[11px] font-bold text-[#123B35] transition hover:bg-white active:scale-[.98] dark:border-[#7AC0AC]/25 dark:bg-[#194E43]/45 dark:text-[#9AC7B8] dark:hover:bg-[#194E43]/70">
                                    <i class="fa-regular fa-paper-plane text-[10px]" aria-hidden="true"></i> Kirim Tautan Reset
                                </button>
                            </form>
                        </div>
                    @endif
                    <div class="mt-4 flex justify-end gap-2.5 max-[480px]:flex-wrap motion-reduce:transition-none">
                        <form method="POST" action="{{ route('logout') }}">
                            @csrf
                            <button class="inline-flex min-h-[40px] items-center justify-center gap-2 rounded-xl border border-rose-300/70 bg-[linear-gradient(145deg,rgba(255,255,255,.62),rgba(255,239,235,.42))] px-4 font-sans text-xs font-bold tracking-[.01em] text-[#A33D32] shadow-[0_6px_18px_rgba(145,60,50,.1),inset_0_1px_0_rgba(255,255,255,.9)] backdrop-blur-xl transition duration-200 hover:-translate-y-0.5 hover:bg-[linear-gradient(145deg,rgba(255,255,255,.8),rgba(252,225,219,.6))] active:scale-[.97] dark:border-rose-300/20 dark:bg-[linear-gradient(145deg,rgba(120,44,38,.42),rgba(82,30,28,.38))] dark:text-[#FFC0B5] dark:shadow-[0_6px_18px_rgba(0,0,0,.24)] dark:hover:border-rose-300/35 dark:hover:bg-[linear-gradient(145deg,rgba(145,52,45,.56),rgba(98,35,32,.5))] dark:hover:text-white motion-reduce:transition-none" type="submit"><i class="fa-solid fa-right-from-bracket text-xs" aria-hidden="true"></i> Keluar</button>
                        </form>
                        <button class="inline-flex min-h-[40px] items-center justify-center gap-2 rounded-xl border border-white/60 bg-[linear-gradient(145deg,rgba(26,111,96,.88),rgba(14,73,66,.78))] px-5 font-sans text-xs font-bold tracking-[.01em] text-white shadow-[0_8px_20px_rgba(14,73,66,.18),inset_0_1px_0_rgba(255,255,255,.4)] backdrop-blur-xl transition duration-200 hover:-translate-y-0.5 hover:bg-[linear-gradient(145deg,rgba(36,132,114,.94),rgba(14,73,66,.86))] active:scale-[.97] dark:border-white/15 dark:bg-[linear-gradient(145deg,rgba(38,108,90,.88),rgba(18,68,58,.82))] dark:shadow-[0_8px_20px_rgba(0,0,0,.28)] dark:hover:bg-[linear-gradient(145deg,rgba(46,124,104,.94),rgba(22,82,70,.88))] motion-reduce:transition-none" type="button" data-profile-edit aria-pressed="false">Edit</button>
                        <button class="hidden min-h-[40px] items-center justify-center gap-2 rounded-xl border border-[#D7D1C9] bg-white/55 px-4 font-sans text-xs font-bold tracking-[.01em] text-[#14544D] backdrop-blur-xl transition duration-200 hover:-translate-y-0.5 hover:bg-white/80 active:scale-[.97] dark:border-white/15 dark:bg-white/[.07] dark:text-[#E5F0EB] dark:hover:bg-white/[.14] dark:hover:text-white motion-reduce:transition-none" type="button" data-profile-cancel hidden>Batal</button>
                        <button class="hidden min-h-[40px] items-center justify-center gap-2 rounded-xl border border-white/50 bg-[linear-gradient(145deg,rgba(26,111,96,.88),rgba(14,73,66,.78))] px-5 font-sans text-xs font-bold tracking-[.01em] text-white shadow-[0_8px_20px_rgba(14,73,66,.18),inset_0_1px_0_rgba(255,255,255,.4)] backdrop-blur-xl transition duration-200 hover:-translate-y-0.5 hover:bg-[linear-gradient(145deg,rgba(36,132,114,.94),rgba(14,73,66,.86))] active:scale-[.97] disabled:cursor-wait disabled:opacity-65 dark:border-white/15 dark:bg-[linear-gradient(145deg,rgba(38,108,90,.88),rgba(18,68,58,.82))] dark:shadow-[0_8px_20px_rgba(0,0,0,.28)] dark:hover:bg-[linear-gradient(145deg,rgba(46,124,104,.94),rgba(22,82,70,.88))] motion-reduce:transition-none" type="submit" form="profile-update-form" data-profile-save hidden>Simpan</button>
                    </div>
                </section>

                <section class="flex min-w-0 flex-col rounded-[15px] border border-white/80 bg-[linear-gradient(145deg,rgba(255,255,255,.84),rgba(255,252,248,.68))] px-5 py-4.5 shadow-[0_12px_30px_rgba(31,45,54,.07),inset_0_1px_0_rgba(255,255,255,.92)] backdrop-blur-xl dark:border-white/[.08] dark:bg-[linear-gradient(145deg,rgba(24,42,39,.84),rgba(15,28,26,.78))] dark:shadow-[0_18px_42px_rgba(0,0,0,.32)] max-[480px]:px-3.5 max-[480px]:py-4 motion-reduce:transition-none" aria-labelledby="profile-reviews-title">
                    <div class="mb-3 flex items-center gap-2.5">
                        <span class="grid h-[34px] w-[34px] shrink-0 place-items-center rounded-lg bg-[#EAF1EF] text-[15px] text-[#123B35] dark:bg-[#194E43]/55 dark:text-[#9AC7B8]" aria-hidden="true"><i class="fa-regular fa-comment-dots"></i></span>
                        <div>
                            <h2 class="[margin:0] [color:#142230] dark:[color:#F5F2EB] [font-size:15px] [font-weight:700] [line-height:1.25]" id="profile-reviews-title">Riwayat Review</h2>
                            <p class="[margin:2px_0_0] [color:#70777A] dark:[color:#BFC8C3] [font-size:11px]">Lihat semua ulasan yang pernah Anda berikan.</p>
                        </div>
                    </div>

                    @forelse ($reviews as $review)
                        <article class="grid grid-cols-[84px_minmax(0,1fr)] items-center gap-3.5 pb-3 {{ $loop->first ? '' : 'border-t border-[#F0ECE6] pt-3 dark:border-white/[.08]' }} max-[480px]:grid-cols-[70px_minmax(0,1fr)] max-[480px]:gap-2.5">
                            <div class="[width:84px] [height:68px] [overflow:hidden] [border-radius:9px] [background:#F1EEE9] dark:[background:#14211F] max-[480px]:[width:70px] max-[480px]:[height:64px] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!">
                                @if ($review->destination?->image)
                                    <img class="[width:100%] [height:100%] [object-fit:cover]" src="{{ \Illuminate\Support\Facades\Storage::disk('public')->url($review->destination->image) }}" alt="{{ $review->destination->name }}" loading="lazy">
                                @else
                                    <span aria-label="Gambar destinasi belum tersedia"><i class="fa-regular fa-image motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!" aria-hidden="true"></i></span>
                                @endif
                            </div>
                            <div class="motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!">
                                <div class="[display:flex] [align-items:baseline] [justify-content:space-between] [gap:10px] max-[480px]:[display:block] motion-reduce:[scroll-behavior:auto]! motion-reduce:[animation-duration:.01ms]! motion-reduce:[animation-iteration-count:1]! motion-reduce:[transition-duration:.01ms]!">
                                    <h3 class="[margin:0] [color:#142230] dark:[color:#F5F2EB] [font-size:13px] [font-weight:700] [line-height:1.3]">{{ $review->destination?->name ?? 'Destinasi tidak tersedia' }}</h3>
                                    <time class="[color:#888B8B] dark:[color:#AEB8B3] [font-size:10px] [white-space:nowrap]" datetime="{{ $review->created_at?->toDateString() }}">{{ $review->created_at?->locale('id')->translatedFormat('j M Y') }}</time>
                                </div>
                                <div class="mt-0.5 flex gap-px text-[15px] leading-none text-[#D7D5D0] dark:text-[#4D5B56]" aria-label="{{ $review->rating }} dari 5 bintang">
                                    @for ($star = 1; $star <= 5; $star++)
                                        <span class="{{ $star <= $review->rating ? 'filled' : '' }} [&.filled]:text-[#E7C400]" aria-hidden="true">★</span>
                                    @endfor
                                </div>
                                <p class="[margin:4px_0_0] [color:#596267] dark:[color:#CFD5D1] [font-size:11px] [line-height:1.45]">{{ $review->review }}</p>
                            </div>
                        </article>
                    @empty
                        <div class="grid min-h-[150px] flex-1 content-center justify-items-center gap-2 text-center text-[#83817E] dark:text-[#BFC8C3]">
                            <i class="fa-regular fa-comment-dots text-[22px] text-[#9A9A94] dark:text-[#8E9B96]" aria-hidden="true"></i>
                            <p class="m-0 text-sm">Anda belum memberikan ulasan destinasi.</p>
                            <a class="text-xs font-semibold text-[#123B35] underline underline-offset-2 hover:text-[#B96142] dark:text-[#9AC7B8] dark:hover:text-[#E38B6D]" href="{{ route('explore.index') }}">Jelajahi destinasi</a>
                        </div>
                    @endforelse

                    @if ($reviews->hasPages())
                        <div class="mt-auto border-t border-[#F0ECE6] pt-3 text-xs dark:border-white/[.08]">
                            {{ $reviews->links() }}
                        </div>
                    @endif
                </section>
            </div>
        </div>
        <section class="mx-auto mb-8 mt-6 w-[min(calc(100%_-_48px),_1120px)] rounded-2xl border border-white/80 bg-[linear-gradient(145deg,rgba(255,255,255,.84),rgba(255,252,248,.68))] p-5 shadow-[0_12px_30px_rgba(31,45,54,.07),inset_0_1px_0_rgba(255,255,255,.92)] backdrop-blur-xl max-[1023px]:w-[calc(100%_-_32px)] max-[480px]:w-[calc(100%_-_20px)] max-[480px]:p-4 dark:border-white/[.08] dark:bg-[linear-gradient(145deg,rgba(24,42,39,.84),rgba(15,28,26,.78))] dark:shadow-[0_18px_42px_rgba(0,0,0,.32)]" aria-labelledby="profile-favorites-title" data-profile-favorites data-user-id="{{ $user->id }}">
            <div class="mb-4 flex items-center justify-between gap-3">
                <div>
                    <h2 id="profile-favorites-title" class="m-0 text-lg font-bold text-[#142230] dark:text-[#F5F2EB]">Destinasi Favorit</h2>
                    <p class="mb-0 mt-1 text-sm text-[#70777A] dark:text-[#BFC8C3]">Destinasi yang Anda simpan dari rekomendasi Home.</p>
                </div>
            </div>
            <div class="grid grid-cols-4 gap-5 max-[1023px]:grid-cols-2 max-[1023px]:gap-4 max-[520px]:grid-cols-1" data-profile-favorites-list>
                <p class="col-span-full m-0 rounded-xl border border-dashed border-[#D8CCBD] px-4 py-7 text-center text-sm text-[#70777A] dark:border-white/15 dark:text-[#BFC8C3]" data-profile-favorites-empty>Belum ada destinasi favorit.</p>
            </div>
        </section>
    </main>

    <div id="destination-detail-modal" class="fixed inset-0 z-[100] grid place-items-center p-4 max-[600px]:p-2" data-destination-modal hidden>
        <div class="absolute inset-0 bg-[#18352F]/25 backdrop-blur-lg transition-opacity duration-300 motion-reduce:transition-none" data-modal-overlay></div>
        <section class="relative z-[1] max-h-[90vh] w-full max-w-[960px] overflow-auto overscroll-contain rounded-2xl border border-white/85 bg-[linear-gradient(145deg,rgba(255,255,255,.86),rgba(250,247,242,.76))] shadow-[0_24px_64px_rgba(27,43,45,.2),inset_0_1px_0_rgba(255,255,255,.98)] backdrop-blur-2xl transition duration-300 motion-reduce:transition-none dark:border-white/20 dark:bg-[linear-gradient(145deg,rgba(35,52,48,.9),rgba(20,33,31,.84))] dark:shadow-[0_24px_64px_rgba(0,0,0,.34),inset_0_1px_0_rgba(255,255,255,.12)] max-[760px]:max-h-[94vh]" role="dialog" aria-modal="true" aria-label="Detail destinasi" tabindex="-1">
            <button type="button" class="sticky top-3 z-[2] float-right -mb-10 mr-3 mt-3 grid h-9 w-9 place-items-center rounded-full border border-white/80 bg-white/75 text-[#123B35] shadow-md backdrop-blur-md transition duration-200 hover:rotate-90 hover:bg-white focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#C66A4A] motion-reduce:transition-none dark:border-white/10 dark:bg-[#14211F]/80 dark:text-[#B8DFD1] dark:hover:bg-[#263A34]" data-modal-close aria-label="Tutup detail destinasi"><svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="m6 6 12 12M18 6 6 18"></path></svg></button>
            <div class="p-5 sm:p-6 max-[760px]:p-4" data-destination-detail-content></div>
        </section>
    </div>

    @include('user.partials.footer')
</body>
</html>
