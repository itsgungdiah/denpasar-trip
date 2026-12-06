@extends('layouts.admin')

@section('title', 'Kelola Destinasi')
@section('page-heading', 'Kelola Destinasi')

@section('content')
<div class="space-y-6">

    {{-- HEADER TEXT --}}
    <div class="flex flex-col justify-between gap-4 sm:flex-row sm:items-center">
        <div>
            <h1 class="mt-0.5 font-display text-3xl font-bold tracking-tight text-[#142230] dark:text-[#F5F2EB] md:text-4xl">
                Kelola <span class="text-[#C66A4A] dark:text-[#E89171]">Destinasi</span>
            </h1>
            <p class="mt-1.5 text-sm text-[#687174] dark:text-[#BFC8C3]">
                Tambah, ubah, atau hapus informasi destinasi wisata di DenpasarTrip.
            </p>
        </div>
        <a href="{{ route('admin.destinations.create', request()->only(['search', 'category', 'page'])) }}" class="inline-flex min-h-[44px] shrink-0 items-center justify-center gap-2.5 rounded-xl border border-white/40 bg-[linear-gradient(135deg,rgba(20,78,66,.92),rgba(12,55,48,.86))] px-5 text-sm font-semibold text-white shadow-[0_8px_20px_rgba(18,59,53,.2),inset_0_1px_0_rgba(255,255,255,.28)] backdrop-blur-xl transition duration-200 hover:-translate-y-0.5 hover:shadow-[0_12px_26px_rgba(18,59,53,.28)] active:scale-[.98] dark:border-white/15 dark:bg-[linear-gradient(135deg,rgba(38,108,90,.88),rgba(18,68,58,.82))] dark:shadow-[0_8px_20px_rgba(0,0,0,.3)]">
            <i class="fa-solid fa-plus text-xs"></i>
            <span>Tambah Destinasi</span>
        </a>
    </div>

    {{-- SEARCH DAN FILTER --}}
    <form action="{{ route('admin.destinations.index') }}" method="GET" class="flex flex-col gap-3 sm:flex-row">
        <div class="relative flex-1">
            <i class="fa-solid fa-magnifying-glass absolute left-4 top-1/2 -translate-y-1/2 text-sm text-[#6E777A] dark:text-[#9AC7B8]"></i>
            <input type="text" name="search" value="{{ request('search') }}" placeholder="Cari nama destinasi..." class="min-h-[44px] w-full rounded-xl border border-white/80 bg-white/65 py-2.5 pl-11 pr-4 text-sm text-[#142230] shadow-[0_4px_14px_rgba(24,38,44,.04),inset_0_1px_0_rgba(255,255,255,.9)] outline-none backdrop-blur-xl transition placeholder:text-[#898D8E] focus:border-[#1B665D]/60 focus:bg-white/85 focus:ring-2 focus:ring-[#1B665D]/15 dark:border-white/10 dark:bg-white/[.06] dark:text-[#F5F2EB] dark:shadow-none dark:placeholder:text-[#8E9B96] dark:focus:border-[#7AC0AC]/60 dark:focus:bg-white/[.1]">
        </div>
        <div class="relative sm:w-56">
            <select name="category" onchange="this.form.submit()" class="min-h-[44px] w-full cursor-pointer appearance-none rounded-xl border border-white/80 bg-white/65 px-4 py-2.5 pr-10 text-sm font-medium text-[#142230] shadow-[0_4px_14px_rgba(24,38,44,.04),inset_0_1px_0_rgba(255,255,255,.9)] outline-none backdrop-blur-xl transition hover:bg-white/85 focus:border-[#1B665D]/60 focus:ring-2 focus:ring-[#1B665D]/15 [color-scheme:light] [&>option]:bg-[#F8F6F1] [&>option]:text-[#142230] dark:border-white/10 dark:bg-white/[.06] dark:text-[#F5F2EB] dark:shadow-none dark:hover:bg-white/[.1] dark:focus:border-[#7AC0AC]/60 dark:[color-scheme:dark] dark:[&>option]:bg-[#172825] dark:[&>option]:text-[#F5F2EB]">
                <option value="">Semua Kategori</option>
                @foreach ($categories as $category)
                    <option value="{{ $category->id }}" {{ request('category') == $category->id ? 'selected' : '' }}>{{ $category->name }}</option>
                @endforeach
            </select>
            <i class="fa-solid fa-chevron-down pointer-events-none absolute right-4 top-1/2 -translate-y-1/2 text-xs text-[#6E777A] dark:text-[#9AC7B8]"></i>
        </div>
        @if (request('search') || request('category'))
            <a href="{{ route('admin.destinations.index') }}" title="Reset pencarian dan filter" aria-label="Reset pencarian dan filter" class="inline-flex h-[44px] w-[44px] shrink-0 items-center justify-center rounded-xl border border-white/80 bg-white/65 text-[#687174] shadow-[0_4px_14px_rgba(24,38,44,.04),inset_0_1px_0_rgba(255,255,255,.9)] backdrop-blur-xl transition hover:bg-white/90 hover:text-[#C66A4A] dark:border-white/10 dark:bg-white/[.06] dark:text-[#C5CBC8] dark:shadow-none dark:hover:bg-white/[.12] dark:hover:text-[#E89171]">
                <i class="fa-solid fa-rotate-left text-base"></i>
            </a>
        @endif
    </form>

    {{-- TABEL DESTINASI --}}
    <div class="overflow-hidden rounded-2xl border border-white/80 bg-[linear-gradient(145deg,rgba(255,255,255,.78),rgba(250,247,242,.58))] shadow-[0_12px_32px_rgba(24,38,44,.06),inset_0_1px_0_rgba(255,255,255,.92)] backdrop-blur-2xl dark:border-white/[.08] dark:bg-[linear-gradient(145deg,rgba(24,42,39,.78),rgba(15,28,26,.72))] dark:shadow-[0_16px_40px_rgba(0,0,0,.3)]">
        @if ($destinations->isEmpty())
            <div class="px-6 py-16 text-center">
                <h3 class="font-display text-xl font-semibold text-[#142230] dark:text-[#F5F2EB]">Belum Ada Destinasi</h3>
                <p class="mt-2 text-sm text-[#687174] dark:text-[#BFC8C3]">Mulai tambahkan destinasi wisata ke DenpasarTrip.</p>
                <a href="{{ route('admin.destinations.create', request()->only(['search', 'category', 'page'])) }}" class="mt-5 inline-flex min-h-[42px] items-center justify-center rounded-xl border border-white/40 bg-[linear-gradient(135deg,rgba(20,78,66,.92),rgba(12,55,48,.86))] px-5 text-sm font-semibold text-white shadow-[0_8px_20px_rgba(18,59,53,.2)] transition hover:-translate-y-0.5 dark:border-white/15">Tambah Destinasi</a>
            </div>
        @else
            <div class="p-3">
                <div class="overflow-x-auto rounded-xl border border-black/[.05] dark:border-white/[.06]">
                    <table class="w-full min-w-[640px] table-fixed border-collapse text-left text-sm">
                        <colgroup>
                            <col class="w-[7%]">
                            <col class="w-[13%]">
                            <col class="w-[27%]">
                            <col class="w-[33%]">
                            <col class="w-[20%]">
                        </colgroup>
                        <thead class="bg-white/60 text-xs uppercase tracking-wider text-[#525E62] dark:bg-white/[.04] dark:text-[#AEB8B4]">
                            <tr>
                                <th class="px-2 py-3 text-center font-semibold">No</th>
                                <th class="px-2 py-3 text-center font-semibold">Gambar</th>
                                <th class="px-3 py-3 font-semibold">Nama Destinasi</th>
                                <th class="px-3 py-3 font-semibold">Kategori</th>
                                <th class="px-2 py-3 text-center font-semibold">Aksi</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-black/[.04] dark:divide-white/[.06]">
                            @foreach ($destinations as $destination)
                                <tr class="transition hover:bg-white/50 dark:hover:bg-white/[.04]">
                                    <td class="px-2 py-2.5 text-center text-xs text-[#687174] dark:text-[#AEB8B4]">{{ $loop->iteration }}</td>
                                    <td class="px-2 py-2.5">
                                        @if ($destination->image)
                                            <img src="{{ asset('storage/' . $destination->image) }}" alt="Foto {{ $destination->name }}" class="mx-auto h-12 w-12 rounded-lg object-cover ring-1 ring-black/5 dark:ring-white/10">
                                        @else
                                            <div class="mx-auto flex h-12 w-12 items-center justify-center rounded-lg bg-white/60 text-[10px] text-[#8A8D8D] dark:bg-white/[.06] dark:text-[#8E9B96]">No Foto</div>
                                        @endif
                                    </td>
                                    <td class="wrap-break-word px-3 py-2.5 font-medium text-[#142230] dark:text-[#F5F2EB]" data-destination-name>{{ $destination->name }}</td>
                                    <td class="px-3 py-2.5">
                                        <div class="flex flex-wrap items-center gap-1.5">
                                            @forelse ($destination->categories as $category)
                                                @php
                                                    $categoryStyles = [
                                                        'Nature' => 'bg-nature-bg text-nature-text dark:bg-[rgba(37,82,52,.6)] dark:text-[#A7D9A8]',
                                                        'Culture' => 'bg-culture-bg text-culture-text dark:bg-[rgba(111,78,24,.58)] dark:text-[#F0D08C]',
                                                        'Art' => 'bg-art-bg text-art-text dark:bg-[rgba(92,61,125,.58)] dark:text-[#D9B8F3]',
                                                        'Culinary' => 'bg-culinary-bg text-culinary-text dark:bg-[rgba(132,65,39,.58)] dark:text-[#FFC09E]',
                                                        'Shopping' => 'bg-shopping-bg text-shopping-text dark:bg-[rgba(35,82,117,.58)] dark:text-[#AED7F5]',
                                                    ];
                                                    $badgeStyle = $categoryStyles[$category->name] ?? 'bg-gray-100 text-gray-700 dark:bg-white/10 dark:text-[#D5DDD9]';
                                                @endphp
                                                <span class="rounded-full px-2.5 py-0.5 text-[11px] font-semibold {{ $badgeStyle }}">{{ $category->name }}</span>
                                            @empty
                                                <span class="text-xs text-[#687174] dark:text-[#AEB8B4]">Belum ada kategori</span>
                                            @endforelse
                                        </div>
                                    </td>
                                    <td class="px-2 py-2.5">
                                        <div class="flex items-center justify-center gap-2">
                                            <a href="{{ route('admin.destinations.edit', array_merge(['destination' => $destination->id], request()->only(['search', 'category', 'page']))) }}" aria-label="Edit {{ $destination->name }}" title="Edit destinasi" class="flex h-9 w-9 items-center justify-center rounded-xl border border-[#123B35]/20 bg-white/55 text-[#123B35] transition hover:bg-[#123B35] hover:text-white dark:border-white/12 dark:bg-white/[.06] dark:text-[#9AC7B8] dark:hover:bg-[#1E5649] dark:hover:text-white">
                                                <i class="fa-solid fa-pen-to-square text-sm"></i>
                                            </a>
                                            <form action="{{ route('admin.destinations.destroy', $destination->id) }}" method="POST" class="delete-destination-form">
                                                @csrf
                                                @method('DELETE')
                                                <input type="hidden" name="return_to" value="{{ request()->fullUrl() }}">
                                                <button type="submit" aria-label="Hapus {{ $destination->name }}" title="Hapus destinasi" class="flex h-9 w-9 items-center justify-center rounded-xl border border-rose-300/60 bg-rose-50/60 text-[#A33D2E] transition hover:bg-[#A33D2E] hover:text-white dark:border-rose-300/20 dark:bg-rose-500/10 dark:text-[#FFACA0] dark:hover:bg-[#A33D2E] dark:hover:text-white">
                                                    <i class="fa-regular fa-trash-can text-sm"></i>
                                                </button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            </div>
            <div class="border-t border-black/[.05] px-5 py-3 text-xs text-[#687174] dark:border-white/[.06] dark:text-[#BFC8C3]">
                Total {{ $destinations->count() }} destinasi wisata
            </div>
        @endif
    </div>

    {{-- FOOTER TABEL DAN PAGINATION --}}
    <div class="flex flex-col gap-4 px-1 py-2 sm:flex-row sm:items-center sm:justify-between">
        <p class="text-xs text-[#687174] dark:text-[#BFC8C3]">
            Menampilkan
            <span class="font-semibold text-[#142230] dark:text-[#F5F2EB]">{{ $destinations->firstItem() ?? 0 }}–{{ $destinations->lastItem() ?? 0 }}</span>
            dari
            <span class="font-semibold text-[#142230] dark:text-[#F5F2EB]">{{ $destinations->total() }}</span>
            destinasi wisata
        </p>
        @if ($destinations->hasPages())
            <nav class="flex flex-wrap items-center justify-center gap-1 rounded-xl border border-white/75 bg-white/45 p-1 backdrop-blur-xl dark:border-white/[.08] dark:bg-white/[.04]" aria-label="Navigasi halaman">
                @if ($destinations->onFirstPage())
                    <span class="flex h-8 w-8 cursor-not-allowed items-center justify-center rounded-lg text-[#687174]/40 dark:text-white/25">
                        <i class="fa-solid fa-chevron-left text-xs"></i>
                    </span>
                @else
                    <a href="{{ $destinations->previousPageUrl() }}" aria-label="Halaman sebelumnya" class="flex h-8 w-8 items-center justify-center rounded-lg text-[#142230] transition hover:bg-white/70 dark:text-[#E5ECE8] dark:hover:bg-white/10">
                        <i class="fa-solid fa-chevron-left text-xs"></i>
                    </a>
                @endif
                @foreach ($destinations->getUrlRange(1, $destinations->lastPage()) as $page => $url)
                    @if ($page == $destinations->currentPage())
                        <span aria-current="page" class="flex h-8 min-w-8 items-center justify-center rounded-lg bg-[#123B35] px-2.5 text-xs font-semibold text-white dark:bg-[#1E5649]">
                            {{ $page }}
                        </span>
                    @else
                        <a href="{{ $url }}" class="flex h-8 min-w-8 items-center justify-center rounded-lg px-2.5 text-xs text-[#142230] transition hover:bg-white/70 dark:text-[#E5ECE8] dark:hover:bg-white/10">
                            {{ $page }}
                        </a>
                    @endif
                @endforeach
                @if ($destinations->hasMorePages())
                    <a href="{{ $destinations->nextPageUrl() }}" aria-label="Halaman berikutnya" class="flex h-8 w-8 items-center justify-center rounded-lg text-[#142230] transition hover:bg-white/70 dark:text-[#E5ECE8] dark:hover:bg-white/10">
                        <i class="fa-solid fa-chevron-right text-xs"></i>
                    </a>
                @else
                    <span class="flex h-8 w-8 cursor-not-allowed items-center justify-center rounded-lg text-[#687174]/40 dark:text-white/25">
                        <i class="fa-solid fa-chevron-right text-xs"></i>
                    </span>
                @endif
            </nav>
        @endif
    </div>
</div>

{{-- MODAL KONFIRMASI HAPUS --}}
<div id="delete-modal" class="fixed inset-0 z-50 hidden items-center justify-center bg-[#0B1C18]/45 p-4 backdrop-blur-md">
    <div id="delete-modal-content" class="w-full max-w-md scale-95 rounded-3xl border border-white/85 bg-[linear-gradient(145deg,rgba(255,255,255,.88),rgba(248,246,241,.76))] p-6 opacity-0 shadow-[0_24px_70px_rgba(16,31,45,.26),inset_0_1px_0_rgba(255,255,255,.95)] backdrop-blur-2xl transition-all duration-200 dark:border-white/15 dark:bg-[linear-gradient(145deg,rgba(28,48,44,.9),rgba(16,30,27,.86))] dark:shadow-[0_24px_70px_rgba(0,0,0,.45)] sm:p-8">
        <div class="mx-auto mb-5 flex h-14 w-14 items-center justify-center rounded-full bg-[#FDEAE6] text-[#A33D2E] dark:bg-[#3D2420] dark:text-[#FF9A8B]">
            <i class="fa-regular fa-trash-can text-xl" aria-hidden="true"></i>
        </div>
        <div class="text-center">
            <h2 class="font-display text-xl font-bold text-[#142230] dark:text-[#F5F2EB]">Hapus Destinasi?</h2>
            <p class="mt-2.5 text-sm leading-6 text-[#687174] dark:text-[#C8D0CC]">Apakah kamu yakin ingin menghapus destinasi <span id="delete-destination-name" class="font-semibold text-[#142230] dark:text-[#F5F2EB]"></span>?</p>
            <p class="mt-1.5 text-xs text-[#A33D2E] dark:text-[#FF9A8B]">Tindakan ini tidak dapat dibatalkan.</p>
        </div>
        <div class="mt-6 flex flex-col-reverse gap-3 sm:flex-row">
            <button type="button" id="cancel-delete" class="flex-1 rounded-xl border border-[#D7D1C9] bg-white/55 px-5 py-3 text-sm font-semibold text-[#27343A] backdrop-blur-md transition hover:bg-white/85 dark:border-white/15 dark:bg-white/[.07] dark:text-[#E4E8E5] dark:hover:bg-white/[.14] dark:hover:text-white">Batal</button>
            <button type="button" id="confirm-delete" class="flex-1 rounded-xl bg-[#A33D2E] px-5 py-3 text-sm font-semibold text-white shadow-[0_8px_20px_rgba(163,61,46,.22)] transition hover:-translate-y-0.5 hover:bg-[#8B3325] focus:outline-none focus:ring-2 focus:ring-[#A33D2E]">
                <i class="fa-regular fa-trash-can mr-2" aria-hidden="true"></i>
                Ya, Hapus
            </button>
        </div>
    </div>
</div>
@endsection
