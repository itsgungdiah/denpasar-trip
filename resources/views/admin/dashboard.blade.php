@extends('layouts.admin')
@section('title', 'Dashboard')
@section('content')
<div class="space-y-6">
    {{-- JUDUL DASHBOARD --}}
    <div class="flex flex-col gap-1">
        <h1 class="font-display text-3xl font-bold tracking-tight text-[#142230] dark:text-[#F5F2EB] md:text-4xl">Admin <span class="text-[#C66A4A] dark:text-[#E89171]">Dashboard</span></h1>
    </div>

    {{-- AKSES CEPAT --}}
    <section class="flex flex-col gap-4 rounded-2xl border border-white/80 bg-[linear-gradient(145deg,rgba(255,255,255,.78),rgba(250,247,242,.58))] px-6 py-5 shadow-[0_12px_32px_rgba(24,38,44,.06),inset_0_1px_0_rgba(255,255,255,.92)] backdrop-blur-2xl dark:border-white/[.08] dark:bg-[linear-gradient(145deg,rgba(24,42,39,.78),rgba(15,28,26,.72))] dark:shadow-[0_16px_40px_rgba(0,0,0,.3)] lg:flex-row lg:items-center lg:justify-between">
        <div>
            <h2 class="font-display text-xl font-semibold text-[#142230] dark:text-[#F5F2EB]">Akses Cepat</h2>
            <p class="mt-1 text-sm text-[#687174] dark:text-[#BFC8C3]">Pilih menu untuk mengelola data destinasi wisata DenpasarTrip.</p>
        </div>
        <div class="flex flex-col gap-2.5 sm:flex-row">
            <a href="{{ route('admin.destinations.create') }}" class="inline-flex min-h-[44px] items-center justify-center gap-2.5 rounded-xl border border-white/40 bg-[linear-gradient(135deg,rgba(20,78,66,.92),rgba(12,55,48,.86))] px-5 text-sm font-semibold text-white shadow-[0_8px_20px_rgba(18,59,53,.2),inset_0_1px_0_rgba(255,255,255,.28)] backdrop-blur-xl transition duration-200 hover:-translate-y-0.5 hover:shadow-[0_12px_26px_rgba(18,59,53,.28)] active:scale-[.98] dark:border-white/15 dark:bg-[linear-gradient(135deg,rgba(38,108,90,.88),rgba(18,68,58,.82))] dark:shadow-[0_8px_20px_rgba(0,0,0,.3)]">
                <i class="fa-solid fa-plus text-xs"></i>
                <span>Tambah Destinasi</span>
            </a>
            <a href="{{ route('admin.destinations.index') }}" class="inline-flex min-h-[44px] items-center justify-center gap-2.5 rounded-xl border border-white/80 bg-white/55 px-5 text-sm font-semibold text-[#142230] shadow-[0_4px_14px_rgba(24,38,44,.05),inset_0_1px_0_rgba(255,255,255,.9)] backdrop-blur-xl transition duration-200 hover:-translate-y-0.5 hover:bg-white/80 active:scale-[.98] dark:border-white/12 dark:bg-white/[.06] dark:text-[#E5ECE8] dark:shadow-none dark:hover:bg-white/[.12] dark:hover:text-white">
                <i class="fa-solid fa-list-ul text-xs"></i>
                <span>Lihat Semua Destinasi</span>
            </a>
        </div>
    </section>

    {{-- KARTU STATISTIK --}}
    <section class="grid grid-cols-1 gap-4 md:grid-cols-2">
        <div class="flex items-center gap-5 rounded-2xl border border-white/80 bg-[linear-gradient(145deg,rgba(255,255,255,.78),rgba(250,247,242,.58))] p-5 shadow-[0_12px_32px_rgba(24,38,44,.06),inset_0_1px_0_rgba(255,255,255,.92)] backdrop-blur-2xl transition duration-200 hover:-translate-y-0.5 dark:border-white/[.08] dark:bg-[linear-gradient(145deg,rgba(24,42,39,.78),rgba(15,28,26,.72))] dark:shadow-[0_16px_40px_rgba(0,0,0,.3)]">
            <div class="flex h-14 w-14 shrink-0 items-center justify-center rounded-2xl bg-[#DCEBDD]/90 text-[#187E1F] shadow-[inset_0_1px_0_rgba(255,255,255,.8)] dark:bg-[#1E4B35]/65 dark:text-[#9FE0A6] dark:shadow-none">
                <i class="fa-solid fa-location-dot text-2xl"></i>
            </div>
            <div>
                <p class="text-xs font-medium text-[#687174] dark:text-[#BFC8C3]">Total Destinasi</p>
                <p class="mt-0.5 font-display text-3xl font-bold text-[#142230] dark:text-[#F5F2EB]">{{ $totalDestinations }}</p>
            </div>
        </div>
        <div class="flex items-center gap-5 rounded-2xl border border-white/80 bg-[linear-gradient(145deg,rgba(255,255,255,.78),rgba(250,247,242,.58))] p-5 shadow-[0_12px_32px_rgba(24,38,44,.06),inset_0_1px_0_rgba(255,255,255,.92)] backdrop-blur-2xl transition duration-200 hover:-translate-y-0.5 dark:border-white/[.08] dark:bg-[linear-gradient(145deg,rgba(24,42,39,.78),rgba(15,28,26,.72))] dark:shadow-[0_16px_40px_rgba(0,0,0,.3)]">
            <div class="flex h-14 w-14 shrink-0 items-center justify-center rounded-2xl bg-[#F8DFD2]/90 text-[#C66A4A] shadow-[inset_0_1px_0_rgba(255,255,255,.8)] dark:bg-[#5E3525]/65 dark:text-[#FFC09E] dark:shadow-none">
                <i class="fa-solid fa-border-all text-2xl"></i>
            </div>
            <div>
                <p class="text-xs font-medium text-[#687174] dark:text-[#BFC8C3]">Total Kategori</p>
                <p class="mt-0.5 font-display text-3xl font-bold text-[#142230] dark:text-[#F5F2EB]">{{ $totalCategories }}</p>
            </div>
        </div>
    </section>

    {{-- DAFTAR TERBARU DAN STATISTIK KATEGORI --}}
    <section class="grid grid-cols-1 gap-5 xl:grid-cols-3">
        {{-- DAFTAR DESTINASI TERBARU --}}
        <div class="rounded-2xl border border-white/80 bg-[linear-gradient(145deg,rgba(255,255,255,.78),rgba(250,247,242,.58))] p-5 shadow-[0_12px_32px_rgba(24,38,44,.06),inset_0_1px_0_rgba(255,255,255,.92)] backdrop-blur-2xl dark:border-white/[.08] dark:bg-[linear-gradient(145deg,rgba(24,42,39,.78),rgba(15,28,26,.72))] dark:shadow-[0_16px_40px_rgba(0,0,0,.3)] xl:col-span-2">
            <div class="mb-4 flex items-center justify-between gap-3">
                <h2 class="font-display text-lg font-bold text-[#142230] dark:text-[#F5F2EB]">Daftar Terbaru</h2>
                <a href="{{ route('admin.destinations.index') }}" class="inline-flex shrink-0 items-center gap-2 rounded-xl border border-white/80 bg-white/55 px-3.5 py-2 text-xs font-semibold text-[#142230] transition hover:bg-white/85 dark:border-white/12 dark:bg-white/[.06] dark:text-[#E5ECE8] dark:hover:bg-white/[.12] dark:hover:text-white">
                    Lihat Semua <i class="fa-solid fa-arrow-right text-[10px]"></i>
                </a>
            </div>
            <div class="overflow-x-auto rounded-xl border border-black/[.05] dark:border-white/[.06]">
                <table class="w-full min-w-[450px] text-left text-sm">
                    <thead class="bg-white/60 text-xs uppercase tracking-wider text-[#525E62] dark:bg-white/[.04] dark:text-[#AEB8B4]">
                        <tr>
                            <th class="px-3 py-3 text-center font-semibold">No</th>
                            <th class="px-3 py-3 font-semibold">Nama Destinasi</th>
                            <th class="px-3 py-3 font-semibold">Kategori</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-black/[.04] dark:divide-white/[.06]">
                        @forelse ($latestDestinations as $destination)
                            <tr class="transition hover:bg-white/50 dark:hover:bg-white/[.04]">
                                <td class="px-3 py-2.5 text-center text-xs text-[#687174] dark:text-[#AEB8B4]">{{ $loop->iteration }}</td>
                                <td class="px-3 py-2.5">
                                    <div class="flex items-center gap-3">
                                        @if ($destination->image)
                                            <img src="{{ asset('storage/' . $destination->image) }}" alt="Foto {{ $destination->name }}" class="h-10 w-14 shrink-0 rounded-lg object-cover ring-1 ring-black/5 dark:ring-white/10">
                                        @else
                                            <div class="flex h-10 w-14 shrink-0 items-center justify-center rounded-lg bg-white/60 text-[#8A8D8D] dark:bg-white/[.06] dark:text-[#8E9B96]"><i class="fa-regular fa-image"></i></div>
                                        @endif
                                        <span class="font-medium text-[#142230] dark:text-[#F5F2EB]">{{ $destination->name }}</span>
                                    </div>
                                </td>
                                <td class="px-3 py-2.5">
                                    <div class="flex flex-wrap gap-1.5">
                                        @forelse ($destination->categories as $category)
                                            @php
                                                $categoryStyles = [
                                                    'Nature' => 'bg-nature-bg text-nature-text dark:bg-[rgba(37,82,52,.6)] dark:text-[#A7D9A8]',
                                                    'Culture' => 'bg-culture-bg text-culture-text dark:bg-[rgba(111,78,24,.58)] dark:text-[#F0D08C]',
                                                    'Art' => 'bg-art-bg text-art-text dark:bg-[rgba(92,61,125,.58)] dark:text-[#D9B8F3]',
                                                    'Culinary' => 'bg-culinary-bg text-culinary-text dark:bg-[rgba(132,65,39,.58)] dark:text-[#FFC09E]',
                                                    'Shopping' => 'bg-shopping-bg text-shopping-text dark:bg-[rgba(35,82,117,.58)] dark:text-[#AED7F5]',
                                                ];
                                            @endphp
                                            <span class="rounded-full px-2.5 py-0.5 text-[11px] font-semibold {{ $categoryStyles[$category->name] ?? 'bg-gray-100 text-gray-700 dark:bg-white/10 dark:text-[#D5DDD9]' }}">{{ $category->name }}</span>
                                        @empty
                                            <span class="text-xs text-[#687174] dark:text-[#AEB8B4]">Belum ada kategori</span>
                                        @endforelse
                                    </div>
                                </td>
                            </tr>
                        @empty
                            <tr>
                                <td colspan="3" class="px-3 py-10 text-center text-sm text-[#687174] dark:text-[#AEB8B4]">Belum ada destinasi wisata.</td>
                            </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </div>

        {{-- STATISTIK KATEGORI --}}
        <div class="rounded-2xl border border-white/80 bg-[linear-gradient(145deg,rgba(255,255,255,.78),rgba(250,247,242,.58))] p-5 shadow-[0_12px_32px_rgba(24,38,44,.06),inset_0_1px_0_rgba(255,255,255,.92)] backdrop-blur-2xl dark:border-white/[.08] dark:bg-[linear-gradient(145deg,rgba(24,42,39,.78),rgba(15,28,26,.72))] dark:shadow-[0_16px_40px_rgba(0,0,0,.3)]">
            <h2 class="font-display text-lg font-bold text-[#142230] dark:text-[#F5F2EB]">Destinasi per Kategori</h2>
            <p class="mt-1 text-xs text-[#687174] dark:text-[#BFC8C3]">Jumlah destinasi di setiap kategori</p>
            <div class="mt-5 space-y-4">
                @php
                    $categoryIcons = [
                        'Nature' => 'fa-solid fa-leaf',
                        'Culture' => 'fa-solid fa-landmark',
                        'Art' => 'fa-solid fa-palette',
                        'Culinary' => 'fa-solid fa-utensils',
                        'Shopping' => 'fa-solid fa-bag-shopping',
                    ];
                    $categoryTextColors = [
                        'Nature' => 'text-nature-text dark:text-[#A7D9A8]',
                        'Culture' => 'text-culture-text dark:text-[#F0D08C]',
                        'Art' => 'text-art-text dark:text-[#D9B8F3]',
                        'Culinary' => 'text-culinary-text dark:text-[#FFC09E]',
                        'Shopping' => 'text-shopping-text dark:text-[#AED7F5]',
                    ];
                    $categoryBarColors = [
                        'Nature' => 'bg-nature-text dark:bg-[#74C483]',
                        'Culture' => 'bg-culture-text dark:bg-[#E2B862]',
                        'Art' => 'bg-art-text dark:bg-[#B88CE6]',
                        'Culinary' => 'bg-culinary-text dark:bg-[#E88C68]',
                        'Shopping' => 'bg-shopping-text dark:bg-[#7AB6E6]',
                    ];
                    $maxCategoryCount = max(1, $categoryStats->max('destinations_count') ?? 0);
                @endphp
                @foreach ($categoryStats as $category)
                    <div class="flex items-center gap-3 rounded-xl border border-white/60 bg-white/40 px-3 py-2.5 dark:border-white/[.06] dark:bg-white/[.03]">
                        <i class="{{ $categoryIcons[$category->name] ?? 'fa-solid fa-tag' }} w-5 text-center text-base {{ $categoryTextColors[$category->name] ?? 'text-[#687174]' }}"></i>
                        <span class="w-20 shrink-0 text-xs font-semibold text-[#142230] dark:text-[#E5ECE8]">{{ $category->name }}</span>
                        <span class="ml-auto text-xs font-bold text-[#142230] dark:text-[#F5F2EB]">{{ $category->destinations_count }}</span>
                        <div class="h-1.5 w-16 shrink-0 overflow-hidden rounded-full bg-black/10 dark:bg-white/10 sm:w-20">
                            <div class="h-full rounded-full {{ $categoryBarColors[$category->name] ?? 'bg-brand-green' }}" style="width: {{ ($category->destinations_count / $maxCategoryCount) * 100 }}%"></div>
                        </div>
                    </div>
                @endforeach
            </div>
        </div>
    </section>
</div>
@endsection
