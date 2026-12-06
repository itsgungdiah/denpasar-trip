<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="color-scheme" content="light dark">
    <title>@yield('title', 'Admin') | DenpasarTrip</title>
    @include('partials.head-fonts')
    <link rel="preconnect" href="https://cdnjs.cloudflare.com" crossorigin>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
    @vite(['resources/css/app.css', 'resources/js/app.js'])
</head>
<body class="relative min-h-screen overflow-x-hidden bg-[#F6F2EB] font-sans text-[#142230] antialiased dark:bg-[#0F1A18] dark:text-[#F5F2EB] motion-reduce:scroll-auto motion-reduce:animate-none motion-reduce:transition-none">
    {{-- Ambient glass backdrop --}}
    <div class="pointer-events-none fixed inset-0 -z-10 overflow-hidden" aria-hidden="true">
        <div class="absolute -left-24 -top-24 h-96 w-96 rounded-full bg-[#123B35]/10 blur-3xl dark:bg-[#2E7D6B]/18"></div>
        <div class="absolute right-[-6rem] top-1/4 h-[28rem] w-[28rem] rounded-full bg-[#C66A4A]/10 blur-3xl dark:bg-[#C66A4A]/12"></div>
        <div class="absolute bottom-[-6rem] left-1/3 h-80 w-80 rounded-full bg-[#8CB8A8]/15 blur-3xl dark:bg-[#194E43]/18"></div>
    </div>

    <div class="min-h-screen md:flex">
        {{-- SIDEBAR --}}
        <aside class="flex w-full shrink-0 flex-col border-b border-white/70 bg-[linear-gradient(160deg,rgba(255,255,255,.78),rgba(248,244,237,.62))] backdrop-blur-2xl dark:border-white/[.08] dark:bg-[linear-gradient(160deg,rgba(22,39,35,.82),rgba(13,25,22,.78))] md:fixed md:inset-y-0 md:left-0 md:w-64 md:border-b-0 md:border-r">
            {{-- LOGO --}}
            <div class="flex items-center gap-3 border-b border-black/[.06] px-6 py-5 dark:border-white/[.08]">
                <img src="{{ asset('images/logo.png') }}" alt="Logo DenpasarTrip" class="h-10 w-10 object-contain">
                <div>
                    <h1 class="text-xl font-bold tracking-tight text-[#142230] dark:text-[#F5F2EB]">Denpasar<span class="text-[#C66A4A]">Trip</span></h1>
                    <p class="text-[10px] font-medium uppercase tracking-[.16em] text-[#6E777A] dark:text-[#9AC7B8]">Admin Panel</p>
                </div>
            </div>

            {{-- NAVIGASI --}}
            <nav class="flex-1 space-y-1.5 px-4 py-5">
                <div class="mb-5 rounded-2xl border border-white/80 bg-[linear-gradient(145deg,rgba(255,255,255,.72),rgba(244,249,246,.52))] p-3.5 shadow-[0_8px_20px_rgba(24,38,44,.05),inset_0_1px_0_rgba(255,255,255,.9)] backdrop-blur-xl dark:border-white/[.08] dark:bg-[linear-gradient(145deg,rgba(32,54,49,.66),rgba(20,36,33,.58))] dark:shadow-[0_8px_20px_rgba(0,0,0,.22)]">
                    <div class="flex items-center gap-3">
                        <div class="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-[linear-gradient(135deg,#18594B,#123B35)] text-white shadow-sm dark:bg-[linear-gradient(135deg,#2A7A68,#194E43)]">
                            <i class="fa-solid fa-user text-sm"></i>
                        </div>
                        <div class="min-w-0 flex-1">
                            <p class="truncate text-sm font-bold text-[#142230] dark:text-[#F5F2EB]">
                                {{ auth()->user()->name }}
                            </p>
                            <span class="mt-1 inline-flex items-center gap-1 rounded-full bg-[#123B35]/10 px-2 py-0.5 text-[10px] font-semibold text-[#123B35] dark:bg-[#9AC7B8]/15 dark:text-[#9AC7B8]">
                                <i class="fa-solid fa-shield-halved text-[9px]"></i>
                                Administrator
                            </span>
                        </div>
                    </div>
                </div>

                <a href="{{ route('admin.dashboard') }}" class="flex items-center gap-3 rounded-xl px-4 py-2.5 text-sm font-semibold transition duration-200 {{ request()->routeIs('admin.dashboard') ? 'border border-white/40 bg-[linear-gradient(135deg,rgba(20,78,66,.92),rgba(12,55,48,.86))] text-white shadow-[0_8px_20px_rgba(18,59,53,.2),inset_0_1px_0_rgba(255,255,255,.25)] dark:border-white/10 dark:bg-[linear-gradient(135deg,rgba(38,108,90,.88),rgba(18,68,58,.82))]' : 'text-[#525E62] hover:bg-white/60 hover:text-[#123B35] dark:text-[#B9C5C0] dark:hover:bg-white/[.07] dark:hover:text-white' }}">
                    <i class="fa-solid fa-house w-5 text-center"></i>
                    <span>Dashboard</span>
                </a>
                <a href="{{ route('admin.destinations.index') }}" class="flex items-center gap-3 rounded-xl px-4 py-2.5 text-sm font-semibold transition duration-200 {{ request()->routeIs('admin.destinations.*') ? 'border border-white/40 bg-[linear-gradient(135deg,rgba(20,78,66,.92),rgba(12,55,48,.86))] text-white shadow-[0_8px_20px_rgba(18,59,53,.2),inset_0_1px_0_rgba(255,255,255,.25)] dark:border-white/10 dark:bg-[linear-gradient(135deg,rgba(38,108,90,.88),rgba(18,68,58,.82))]' : 'text-[#525E62] hover:bg-white/60 hover:text-[#123B35] dark:text-[#B9C5C0] dark:hover:bg-white/[.07] dark:hover:text-white' }}">
                    <i class="fa-solid fa-location-dot w-5 text-center"></i>
                    <span>Kelola Destinasi</span>
                </a>
            </nav>

            {{-- LOGOUT --}}
            <form action="{{ route('logout') }}" method="POST" class="mt-auto border-t border-black/[.06] px-4 py-4 dark:border-white/[.08]">
                @csrf
                <button type="submit" class="flex w-full items-center gap-3 rounded-xl px-4 py-2.5 text-sm font-semibold text-[#A33D2E] transition duration-200 hover:bg-rose-500/10 hover:text-[#8B3325] dark:text-[#FFACA0] dark:hover:bg-rose-500/15 dark:hover:text-white">
                    <i class="fa-solid fa-right-from-bracket w-5 text-center"></i>
                    <span>Keluar</span>
                </button>
            </form>
        </aside>

        {{-- MAIN PAGE --}}
        <main class="min-w-0 flex-1 md:ml-64">
            <section class="mx-auto max-w-7xl p-5 md:p-8 lg:p-10">
                @if (session('success'))
                    <div class="mb-6 rounded-2xl border border-emerald-200/80 bg-emerald-50/80 px-5 py-3.5 text-sm font-medium text-[#185344] shadow-[0_8px_20px_rgba(24,83,68,.06),inset_0_1px_0_rgba(255,255,255,.85)] backdrop-blur-xl dark:border-emerald-300/20 dark:bg-emerald-950/45 dark:text-[#CBE9D6]" role="status">
                        {{ session('success') }}
                    </div>
                @endif
                @yield('content')
            </section>
        </main>
    </div>
</body>
</html>
