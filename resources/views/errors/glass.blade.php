@php
    $isAdmin = auth()->check() && auth()->user()?->role === 'admin';
    $homeUrl = $isAdmin ? route('admin.dashboard') : route('user.dashboard');
    $homeLabel = $isAdmin ? 'Dashboard Admin' : 'Kembali ke Beranda';
@endphp
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="color-scheme" content="light dark">
    <title>{{ $code }} — {{ $pageTitle }} | DenpasarTrip</title>
    @include('partials.head-fonts')
    <link rel="preconnect" href="https://cdnjs.cloudflare.com" crossorigin>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    @vite(['resources/css/app.css', 'resources/js/app.js'])
</head>
<body class="min-h-dvh bg-[#F7F3EC] font-sans text-[#142230] antialiased dark:bg-[#14211F] dark:text-[#F5F2EB]">
    <main class="relative isolate flex min-h-dvh items-center justify-center overflow-hidden px-4 py-16 sm:px-8">
        <img src="{{ asset('images/login.png') }}" alt="" aria-hidden="true" decoding="async" class="absolute inset-0 -z-20 h-full w-full object-cover object-center dark:hidden">
        <img src="{{ asset('images/login-dark.png') }}" alt="" aria-hidden="true" decoding="async" class="absolute inset-0 -z-20 hidden h-full w-full object-cover object-center dark:block">
        <div class="pointer-events-none absolute inset-0 -z-10 bg-[linear-gradient(145deg,rgba(247,243,236,.52),rgba(16,37,43,.28))] dark:bg-[linear-gradient(145deg,rgba(12,24,22,.65),rgba(8,20,17,.82))]" aria-hidden="true"></div>
        <div class="pointer-events-none absolute -left-24 -top-24 -z-10 h-80 w-80 rounded-full bg-[#123B35]/15 blur-3xl dark:bg-[#2E7D6B]/20" aria-hidden="true"></div>
        <div class="pointer-events-none absolute -bottom-24 -right-24 -z-10 h-80 w-80 rounded-full bg-[#C66A4A]/15 blur-3xl dark:bg-[#C66A4A]/15" aria-hidden="true"></div>

        <a href="{{ $homeUrl }}" class="absolute left-5 top-5 z-10 inline-flex items-center gap-2.5 rounded-full border border-white/60 bg-white/45 px-3.5 py-1.5 text-lg font-extrabold tracking-tight text-[#142230] shadow-[0_8px_24px_rgba(16,31,45,.12),inset_0_1px_0_rgba(255,255,255,.85)] backdrop-blur-xl transition hover:bg-white/65 dark:border-white/15 dark:bg-[#14211F]/60 dark:text-[#F5F2EB] dark:hover:bg-[#14211F]/80 sm:left-8 sm:top-7" aria-label="DenpasarTrip">
            <img src="{{ asset('images/logo.png') }}" alt="" class="h-8 w-8 object-contain">
            <span>Denpasar<span class="text-[#C66A4A] dark:text-[#E89171]">Trip</span></span>
        </a>

        <section class="relative z-10 w-full max-w-lg rounded-[1.75rem] border border-white/85 bg-[linear-gradient(145deg,rgba(255,255,255,.86),rgba(247,243,236,.72))] p-7 text-center shadow-[0_28px_80px_rgba(8,28,35,.24),inset_0_1px_0_rgba(255,255,255,.95)] backdrop-blur-2xl dark:border-white/15 dark:bg-[linear-gradient(145deg,rgba(23,39,35,.88),rgba(13,30,26,.82))] dark:shadow-[0_28px_80px_rgba(0,0,0,.48),inset_0_1px_0_rgba(255,255,255,.08)] sm:p-9" aria-labelledby="error-page-title">
            <div class="mx-auto mb-5 grid h-16 w-16 place-items-center rounded-2xl border border-white/80 bg-[linear-gradient(145deg,rgba(253,234,230,.92),rgba(255,244,241,.75))] text-[#A33D2E] shadow-[0_10px_24px_rgba(163,61,46,.14),inset_0_1px_0_rgba(255,255,255,.9)] backdrop-blur-xl dark:border-rose-300/20 dark:bg-[linear-gradient(145deg,rgba(61,36,32,.85),rgba(44,24,21,.75))] dark:text-[#FF9A8B]">
                <i class="fa-solid {{ $icon }} text-2xl" aria-hidden="true"></i>
            </div>

            <span class="inline-flex items-center gap-1.5 rounded-full border border-[#C66A4A]/25 bg-[#FDEAE6]/75 px-3 py-1 text-[11px] font-bold uppercase tracking-[.14em] text-[#A33D2E] backdrop-blur-md dark:border-[#E89171]/25 dark:bg-[#3D2420]/70 dark:text-[#F2B7A5]">
                Error {{ $code }} · {{ $label }}
            </span>

            <h1 id="error-page-title" class="mt-4 font-display text-3xl font-bold tracking-tight text-[#142230] dark:text-[#F5F2EB] sm:text-4xl">
                {{ $titleLead }} <span class="text-[#C66A4A] dark:text-[#E89171]">{{ $titleAccent }}</span>
            </h1>

            <p class="mx-auto mt-3 max-w-md text-sm leading-relaxed text-[#59646B] dark:text-[#C5CBC8]">
                {{ $description }}
            </p>

            <div class="mt-7 flex flex-col-reverse justify-center gap-3 sm:flex-row">
                <button type="button" onclick="history.back()" class="inline-flex min-h-[44px] items-center justify-center gap-2 rounded-xl border border-white/80 bg-white/55 px-5 text-sm font-semibold text-[#142230] shadow-[0_6px_18px_rgba(20,34,48,.06),inset_0_1px_0_rgba(255,255,255,.9)] backdrop-blur-xl transition duration-200 hover:-translate-y-0.5 hover:bg-white/85 active:scale-[.98] dark:border-white/15 dark:bg-white/[.06] dark:text-[#E5ECE8] dark:shadow-none dark:hover:bg-white/[.12]">
                    <i class="fa-solid fa-arrow-left text-xs" aria-hidden="true"></i>
                    <span>Kembali</span>
                </button>
                <a href="{{ $homeUrl }}" class="inline-flex min-h-[44px] items-center justify-center gap-2 rounded-xl border border-white/40 bg-[linear-gradient(135deg,rgba(20,78,66,.94),rgba(12,55,48,.86))] px-6 text-sm font-semibold text-white shadow-[0_10px_24px_rgba(18,59,53,.22),inset_0_1px_0_rgba(255,255,255,.3)] backdrop-blur-xl transition duration-200 hover:-translate-y-0.5 hover:shadow-[0_14px_28px_rgba(18,59,53,.28)] active:scale-[.98] dark:border-white/15 dark:bg-[linear-gradient(135deg,rgba(38,108,90,.9),rgba(18,68,58,.84))]">
                    <i class="fa-solid fa-house text-xs" aria-hidden="true"></i>
                    <span>{{ $homeLabel }}</span>
                </a>
            </div>
        </section>
    </main>
</body>
</html>
