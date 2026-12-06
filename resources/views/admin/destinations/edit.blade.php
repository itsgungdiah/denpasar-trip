@extends('layouts.admin')

@section('title', 'Edit Destinasi')

@section('content')

@php
    $categoryIcons = [
        'Nature' => ['icon' => 'fa-solid fa-leaf', 'color' => 'text-nature-text dark:text-[#A7D9A8]'],
        'Culture' => ['icon' => 'fa-solid fa-landmark', 'color' => 'text-culture-text dark:text-[#F0D08C]'],
        'Art' => ['icon' => 'fa-solid fa-palette', 'color' => 'text-art-text dark:text-[#D9B8F3]'],
        'Culinary' => ['icon' => 'fa-solid fa-utensils', 'color' => 'text-culinary-text dark:text-[#FFC09E]'],
        'Shopping' => ['icon' => 'fa-solid fa-bag-shopping', 'color' => 'text-shopping-text dark:text-[#AED7F5]'],
    ];

    $oldOpeningHours = is_string(old('opening_hours')) ? json_decode(old('opening_hours'), true) : null;
    $oldEntranceFee = is_string(old('entrance_fee')) ? json_decode(old('entrance_fee'), true) : null;
    $oldAverageSpending = is_string(old('average_spending')) ? json_decode(old('average_spending'), true) : null;

    $openingHours = is_array($oldOpeningHours) ? $oldOpeningHours : (is_array($openingHours ?? null) ? $openingHours : []);
    $savedSchedules = $openingHours['schedules'] ?? [];
    $savedOperatingNote = $openingHours['notes'] ?? '';

    $entranceFee = is_array($oldEntranceFee) ? $oldEntranceFee : (is_array($entranceFee ?? null) ? $entranceFee : []);
    $savedEntranceType = $entranceFee['type'] ?? 'fixed';
    $savedEntranceAmount = $entranceFee['amount'] ?? '';
    $savedEntranceMin = $entranceFee['min'] ?? '';
    $savedEntranceMax = $entranceFee['max'] ?? '';
    $savedEntranceNote = $entranceFee['notes'] ?? '';

    $averageSpending = is_array($oldAverageSpending) ? $oldAverageSpending : (is_array($averageSpending ?? null) ? $averageSpending : []);
    $savedSpendingType = $averageSpending['type'] ?? 'fixed';
    $savedSpendingAmount = $averageSpending['amount'] ?? '';
    $savedSpendingMin = $averageSpending['min'] ?? '';
    $savedSpendingMax = $averageSpending['max'] ?? '';
    $savedSpendingNote = $averageSpending['notes'] ?? '';

    if (empty($savedSchedules)) {
        $savedSchedules = [['days' => [], 'hours' => '']];
    }

    $selectedCategories = old('categories', $destination->categories->pluck('id')->all());
    $returnUrl = old('return_to', route('admin.destinations.index', request()->only(['search', 'category', 'page'])));
    $glassSection = 'rounded-2xl border border-white/80 bg-[linear-gradient(145deg,rgba(255,255,255,.78),rgba(250,247,242,.58))] p-5 shadow-[0_12px_32px_rgba(24,38,44,.06),inset_0_1px_0_rgba(255,255,255,.92)] backdrop-blur-2xl dark:border-white/[.08] dark:bg-[linear-gradient(145deg,rgba(24,42,39,.78),rgba(15,28,26,.72))] dark:shadow-[0_16px_40px_rgba(0,0,0,.3)] sm:p-7';
    $glassInput = 'w-full rounded-xl border border-black/10 bg-white/65 px-4 py-3 text-sm text-[#142230] outline-none backdrop-blur-xl transition placeholder:text-[#898D8E] focus:border-[#1B665D]/60 focus:bg-white/90 focus:ring-2 focus:ring-[#1B665D]/15 dark:border-white/10 dark:bg-white/[.06] dark:text-[#F5F2EB] dark:placeholder:text-[#8E9B96] dark:focus:border-[#7AC0AC]/60 dark:focus:bg-white/[.1]';
@endphp

<div class="mx-auto w-full max-w-6xl space-y-6">

    {{-- HEADER HALAMAN --}}
    <div class="flex flex-col gap-1.5">
        <h1 class="font-display text-3xl font-bold tracking-tight text-[#142230] dark:text-[#F5F2EB] sm:text-4xl">Edit <span class="text-[#C66A4A] dark:text-[#E89171]">Destinasi</span></h1>
        <p class="text-sm text-[#687174] dark:text-[#BFC8C3]">Perbarui informasi destinasi wisata yang sudah tersimpan.</p>
    </div>

    {{-- PESAN VALIDASI --}}
    @if ($errors->any())
        <div class="rounded-2xl border border-rose-200/80 bg-rose-50/80 p-4 text-sm text-[#913E2D] backdrop-blur-xl dark:border-rose-400/20 dark:bg-rose-950/40 dark:text-[#F2B7A5]">
            <p class="mb-2 font-semibold">Ada data yang perlu diperbaiki:</p>
            <ul class="list-inside list-disc space-y-1">
                @foreach ($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    {{-- FORM EDIT DESTINASI --}}
    <form action="{{ route('admin.destinations.update', $destination->id) }}" method="POST" enctype="multipart/form-data" class="space-y-6">
        @csrf
        @method('PUT')
        <input type="hidden" name="return_to" value="{{ $returnUrl }}">

        {{-- INFORMASI DESTINASI --}}
        <section class="{{ $glassSection }}">
            <div class="mb-6">
                <h2 class="font-display text-xl font-bold text-[#142230] dark:text-[#F5F2EB]">Informasi Destinasi</h2>
                <p class="mt-1 text-xs text-[#687174] dark:text-[#BFC8C3]">Informasi utama tentang tempat wisata.</p>
            </div>

            {{-- NAMA DESTINASI --}}
            <div class="mb-5">
                <label for="name" class="mb-2 block text-xs font-semibold text-[#28333A] dark:text-[#E5ECE8]">Nama Destinasi <span class="text-red-600 dark:text-red-400">*</span></label>
                <input id="name" name="name" type="text" value="{{ old('name', $destination->name) }}" required maxlength="255" placeholder="Contoh: Monumen Bajra Sandhi" class="{{ $glassInput }}">
            </div>

            {{-- KATEGORI DESTINASI --}}
            <fieldset class="mb-5">
                <legend class="mb-2.5 text-xs font-semibold text-[#28333A] dark:text-[#E5ECE8]">Kategori <span class="text-red-600 dark:text-red-400">*</span></legend>
                <div class="flex flex-wrap gap-2.5">
                    @foreach ($categories as $category)
                        @php($icon = $categoryIcons[$category->name] ?? ['icon' => 'fa-solid fa-tag', 'color' => 'text-[#687174]'])
                        <label class="inline-flex cursor-pointer items-center gap-2.5 rounded-xl border border-black/10 bg-white/60 px-4 py-2.5 text-sm font-medium text-[#142230] backdrop-blur-md transition hover:border-[#1B665D]/50 has-[:checked]:border-[#1B665D] has-[:checked]:bg-[#123B35]/10 dark:border-white/10 dark:bg-white/[.05] dark:text-[#E5ECE8] dark:hover:border-[#7AC0AC]/50 dark:has-[:checked]:border-[#7AC0AC] dark:has-[:checked]:bg-[#1E5649]/50">
                            <input type="checkbox" name="categories[]" value="{{ $category->id }}" @checked(in_array($category->id, $selectedCategories)) class="h-4 w-4 accent-[#123B35]">
                            <i class="{{ $icon['icon'] }} {{ $icon['color'] }}" aria-hidden="true"></i>
                            <span>{{ $category->name }}</span>
                        </label>
                    @endforeach
                </div>
                <p class="mt-2 text-xs text-[#687174] dark:text-[#AEB8B4]">Pilih satu atau lebih kategori.</p>
            </fieldset>

            {{-- DESKRIPSI DESTINASI --}}
            <div class="mb-5">
                <div class="mb-2 flex items-center justify-between gap-4">
                    <label for="description" class="text-xs font-semibold text-[#28333A] dark:text-[#E5ECE8]">Deskripsi <span class="text-red-600 dark:text-red-400">*</span></label>
                    <span class="text-xs text-[#687174] dark:text-[#AEB8B4]"><span id="description-count">{{ strlen(old('description', $destination->description ?? '')) }}</span>/1000</span>
                </div>
                <textarea id="description" name="description" rows="5" maxlength="1000" required placeholder="Tuliskan deskripsi destinasi wisata di sini..." class="{{ $glassInput }} resize-y">{{ old('description', $destination->description) }}</textarea>
            </div>

            {{-- FOTO DESTINASI --}}
            <div>
                <label for="image" class="mb-2 block text-xs font-semibold text-[#28333A] dark:text-[#E5ECE8]">Foto Destinasi</label>
                @if ($destination->image)
                    <div class="mb-4 rounded-2xl border border-black/[.08] bg-white/45 p-4 backdrop-blur-md dark:border-white/[.08] dark:bg-white/[.03]">
                        <p class="mb-2.5 text-xs font-semibold text-[#28333A] dark:text-[#E5ECE8]">Foto saat ini</p>
                        <img src="{{ asset('storage/' . $destination->image) }}" alt="Foto {{ $destination->name }}" class="h-44 w-full rounded-xl object-cover ring-1 ring-black/5 dark:ring-white/10 sm:w-72">
                    </div>
                @endif
                <label for="image" class="flex min-h-36 cursor-pointer flex-col items-center justify-center rounded-2xl border border-dashed border-black/15 bg-white/45 px-5 py-7 text-center backdrop-blur-md transition hover:border-[#1B665D] hover:bg-white/65 dark:border-white/15 dark:bg-white/[.04] dark:hover:border-[#7AC0AC]/60 dark:hover:bg-white/[.07]">
                    <i class="fa-regular fa-image mb-2.5 text-3xl text-[#687174] dark:text-[#9AC7B8]" aria-hidden="true"></i>
                    <span class="text-sm font-medium text-[#142230] dark:text-[#F5F2EB]">Klik untuk mengganti foto</span>
                    <span class="mt-1 text-xs text-[#687174] dark:text-[#AEB8B4]">JPG, JPEG, PNG, atau WEBP (maksimal 2 MB)</span>
                    <span id="image-filename" class="mt-2 break-all text-xs font-medium text-[#123B35] dark:text-[#9AC7B8]"></span>
                    <input id="image" name="image" type="file" accept=".jpg,.jpeg,.png,.webp,image/jpeg,image/png,image/webp" class="sr-only">
                </label>
                <p class="mt-2 text-xs text-[#687174] dark:text-[#AEB8B4]">Kosongkan jika tidak ingin mengganti foto saat ini.</p>
            </div>

            {{-- LINK GOOGLE MAPS --}}
            <div class="mt-5">
                <label for="google_maps_url" class="mb-2 block text-xs font-semibold text-[#28333A] dark:text-[#E5ECE8]">Link Lokasi (Google Maps)</label>
                <div class="flex items-center gap-3 rounded-xl border border-black/10 bg-white/65 px-4 backdrop-blur-xl focus-within:border-[#1B665D]/60 focus-within:ring-2 focus-within:ring-[#1B665D]/15 dark:border-white/10 dark:bg-white/[.06] dark:focus-within:border-[#7AC0AC]/60">
                    <i class="fa-solid fa-link text-xs text-[#687174] dark:text-[#9AC7B8]" aria-hidden="true"></i>
                    <input id="google_maps_url" name="google_maps_url" type="url" value="{{ old('google_maps_url', $destination->google_maps_url) }}" placeholder="Contoh: https://maps.google.com/..." class="w-full border-0 bg-transparent py-3 text-sm text-[#142230] outline-none placeholder:text-[#898D8E] focus:ring-0 dark:text-[#F5F2EB] dark:placeholder:text-[#8E9B96]">
                </div>
            </div>
        </section>

        {{-- JAM OPERASIONAL --}}
        <section class="{{ $glassSection }}">
            <div class="mb-5">
                <h2 class="font-display text-xl font-bold text-[#142230] dark:text-[#F5F2EB]">Jam Operasional</h2>
                <p class="mt-1 text-xs text-[#687174] dark:text-[#BFC8C3]">Perbarui jadwal operasional destinasi.</p>
            </div>

            <div id="operating-hours-container" class="space-y-4">
                @foreach (old('operating_hours', collect($savedSchedules)->map(fn ($schedule) => ['days' => $schedule['days'] ?? [], 'time' => $schedule['hours'] ?? ''])->all()) as $index => $schedule)
                    <div class="operating-hours-item rounded-2xl border border-black/[.08] bg-white/45 p-4 backdrop-blur-md dark:border-white/[.08] dark:bg-white/[.03]">
                        <div class="mb-3 flex items-center justify-between gap-3">
                            <h3 class="text-sm font-bold text-[#142230] dark:text-[#F5F2EB]">Jadwal <span class="schedule-number">{{ $loop->iteration }}</span> <span class="text-red-500">*</span></h3>
                            <button type="button" class="remove-schedule rounded-xl px-3 py-2 text-sm text-[#A33D2E] transition hover:bg-rose-500/10 dark:text-[#FFACA0] dark:hover:bg-rose-500/15" title="Hapus jadwal" aria-label="Hapus jadwal"><i class="fa-solid fa-trash-can" aria-hidden="true"></i></button>
                        </div>
                        <div class="mb-4">
                            <label class="mb-2 block text-xs font-semibold text-[#28333A] dark:text-[#E5ECE8]">Hari <span class="text-red-500">*</span></label>
                            <div class="flex flex-wrap gap-2">
                                @foreach (['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'] as $day)
                                    <label class="day-option cursor-pointer">
                                        <input type="checkbox" name="operating_hours[{{ $index }}][days][]" value="{{ $day }}" @checked(in_array($day, $schedule['days'] ?? [])) class="peer sr-only">
                                        <span class="inline-flex rounded-xl border border-black/10 bg-white/60 px-3 py-1.5 text-xs font-medium text-[#525E62] transition hover:border-[#1B665D] peer-checked:border-[#123B35] peer-checked:bg-[#123B35] peer-checked:text-white dark:border-white/10 dark:bg-white/[.05] dark:text-[#C5CBC8] dark:peer-checked:border-[#7AC0AC] dark:peer-checked:bg-[#1E5649] dark:peer-checked:text-white">{{ $day }}</span>
                                    </label>
                                @endforeach
                                <label class="day-option cursor-pointer">
                                    <input type="checkbox" name="operating_hours[{{ $index }}][every_day]" value="1" @checked(count($schedule['days'] ?? []) === 7) class="every-day-checkbox peer sr-only">
                                    <span class="inline-flex rounded-xl border border-black/10 bg-white/60 px-3 py-1.5 text-xs font-medium text-[#525E62] transition hover:border-[#1B665D] peer-checked:border-[#123B35] peer-checked:bg-[#123B35] peer-checked:text-white dark:border-white/10 dark:bg-white/[.05] dark:text-[#C5CBC8] dark:peer-checked:border-[#7AC0AC] dark:peer-checked:bg-[#1E5649] dark:peer-checked:text-white">Setiap Hari</span>
                                </label>
                            </div>
                        </div>
                        <div>
                            <label class="mb-2 block text-xs font-semibold text-[#28333A] dark:text-[#E5ECE8]">Jam <span class="text-red-500">*</span></label>
                            <input type="text" name="operating_hours[{{ $index }}][time]" value="{{ $schedule['time'] ?? '' }}" placeholder="08.00-17.00" class="{{ $glassInput }}">
                        </div>
                    </div>
                @endforeach
            </div>

            <button type="button" id="add-operating-hours" class="mt-4 flex w-full items-center justify-center gap-2 rounded-xl border border-[#123B35]/30 bg-white/55 px-4 py-3 text-sm font-semibold text-[#123B35] backdrop-blur-md transition hover:bg-[#123B35] hover:text-white dark:border-white/15 dark:bg-white/[.06] dark:text-[#9AC7B8] dark:hover:bg-[#1E5649] dark:hover:text-white">
                <i class="fa-solid fa-plus text-xs" aria-hidden="true"></i>
                Tambah Jadwal
            </button>

            <div class="mt-5">
                <label for="operating_hours_note" class="mb-2 block text-xs font-semibold text-[#28333A] dark:text-[#E5ECE8]">Catatan Operasional (Opsional)</label>
                <textarea id="operating_hours_note" name="operating_hours_note" rows="3" placeholder="Contoh: Jam operasional dapat berubah saat hari raya." class="{{ $glassInput }}">{{ old('operating_hours_note', $savedOperatingNote) }}</textarea>
            </div>
        </section>

        {{-- INFORMASI BIAYA --}}
        <section class="{{ $glassSection }}">
            <div class="mb-6">
                <h2 class="font-display text-xl font-bold text-[#142230] dark:text-[#F5F2EB]">Informasi Biaya</h2>
                <p class="mt-1 text-xs text-[#687174] dark:text-[#BFC8C3]">Perbarui informasi tiket masuk dan perkiraan pengeluaran.</p>
            </div>

            <div class="grid grid-cols-1 gap-5 lg:grid-cols-2">
                {{-- TIKET MASUK --}}
                <fieldset class="rounded-2xl border border-black/[.08] bg-white/40 p-5 backdrop-blur-md dark:border-white/[.08] dark:bg-white/[.03]">
                    <legend class="px-1.5 font-display text-lg font-bold text-[#142230] dark:text-[#F5F2EB]">Tiket Masuk <span class="text-red-600 dark:text-red-400">*</span></legend>
                    <div class="mt-3 space-y-3.5">
                        <label class="flex cursor-pointer items-center gap-3 text-sm text-[#142230] dark:text-[#E5ECE8]">
                            <input type="radio" name="entrance_fee_type" value="free" @checked(old('entrance_fee_type', $savedEntranceType) === 'free') class="h-4 w-4 accent-[#123B35]">
                            <span>Gratis</span>
                        </label>
                        <label class="flex cursor-pointer items-center gap-3 text-sm text-[#142230] dark:text-[#E5ECE8]">
                            <input type="radio" name="entrance_fee_type" value="fixed" @checked(old('entrance_fee_type', $savedEntranceType) === 'fixed') class="h-4 w-4 accent-[#123B35]">
                            <span>Satu harga</span>
                        </label>
                        <div id="entrance-fixed-fields" class="ml-7">
                            <label for="entrance_fee_fixed" class="sr-only">Nominal tiket masuk</label>
                            <input id="entrance_fee_fixed" name="entrance_fee_fixed" type="number" min="0" step="1" value="{{ old('entrance_fee_fixed', $savedEntranceAmount) }}" placeholder="Contoh: 25000" class="{{ $glassInput }}">
                        </div>
                        <label class="flex cursor-pointer items-center gap-3 text-sm text-[#142230] dark:text-[#E5ECE8]">
                            <input type="radio" name="entrance_fee_type" value="range" @checked(old('entrance_fee_type', $savedEntranceType) === 'range') class="h-4 w-4 accent-[#123B35]">
                            <span>Rentang harga</span>
                        </label>
                        <div id="entrance-range-fields" class="ml-7 grid grid-cols-[1fr_auto_1fr] items-center gap-2">
                            <input name="entrance_fee_min" type="number" min="0" step="1" value="{{ old('entrance_fee_min', $savedEntranceMin) }}" placeholder="Min" aria-label="Harga tiket minimum" class="{{ $glassInput }} px-3">
                            <span class="text-[#687174] dark:text-[#AEB8B4]">—</span>
                            <input name="entrance_fee_max" type="number" min="0" step="1" value="{{ old('entrance_fee_max', $savedEntranceMax) }}" placeholder="Maks" aria-label="Harga tiket maksimum" class="{{ $glassInput }} px-3">
                        </div>
                    </div>
                    <div class="mt-5">
                        <label for="entrance_fee_note" class="mb-2 block text-xs font-semibold text-[#28333A] dark:text-[#E5ECE8]">Catatan (Opsional)</label>
                        <textarea id="entrance_fee_note" name="entrance_fee_note" rows="3" placeholder="Contoh: Harga berbeda untuk anak-anak dan dewasa." class="{{ $glassInput }}">{{ old('entrance_fee_note', $savedEntranceNote) }}</textarea>
                    </div>
                </fieldset>

                {{-- PERKIRAAN PENGELUARAN --}}
                <fieldset class="rounded-2xl border border-black/[.08] bg-white/40 p-5 backdrop-blur-md dark:border-white/[.08] dark:bg-white/[.03]">
                    <legend class="px-1.5 font-display text-lg font-bold text-[#142230] dark:text-[#F5F2EB]">Perkiraan Pengeluaran</legend>
                    <div class="mt-3 space-y-3.5">
                        <label class="flex cursor-pointer items-center gap-3 text-sm text-[#142230] dark:text-[#E5ECE8]">
                            <input type="radio" name="average_spending_type" value="fixed" @checked(old('average_spending_type', $savedSpendingType) === 'fixed') class="h-4 w-4 accent-[#123B35]">
                            <span>Satu harga</span>
                        </label>
                        <div id="spending-fixed-fields" class="ml-7">
                            <label for="average_spending_fixed" class="sr-only">Nominal perkiraan pengeluaran</label>
                            <input id="average_spending_fixed" name="average_spending_fixed" type="number" min="0" step="1" value="{{ old('average_spending_fixed', $savedSpendingAmount) }}" placeholder="Contoh: 25000" class="{{ $glassInput }}">
                        </div>
                        <label class="flex cursor-pointer items-center gap-3 text-sm text-[#142230] dark:text-[#E5ECE8]">
                            <input type="radio" name="average_spending_type" value="range" @checked(old('average_spending_type', $savedSpendingType) === 'range') class="h-4 w-4 accent-[#123B35]">
                            <span>Rentang harga</span>
                        </label>
                        <div id="spending-range-fields" class="ml-7 grid grid-cols-[1fr_auto_1fr] items-center gap-2">
                            <input name="average_spending_min" type="number" min="0" step="1" value="{{ old('average_spending_min', $savedSpendingMin) }}" placeholder="Min" aria-label="Pengeluaran minimum" class="{{ $glassInput }} px-3">
                            <span class="text-[#687174] dark:text-[#AEB8B4]">—</span>
                            <input name="average_spending_max" type="number" min="0" step="1" value="{{ old('average_spending_max', $savedSpendingMax) }}" placeholder="Maks" aria-label="Pengeluaran maksimum" class="{{ $glassInput }} px-3">
                        </div>
                    </div>
                    <div class="mt-5">
                        <label for="average_spending_note" class="mb-2 block text-xs font-semibold text-[#28333A] dark:text-[#E5ECE8]">Catatan (Opsional)</label>
                        <textarea id="average_spending_note" name="average_spending_note" rows="3" placeholder="Contoh: Pengeluaran bergantung pada aktivitas yang dipilih." class="{{ $glassInput }}">{{ old('average_spending_note', $savedSpendingNote) }}</textarea>
                    </div>
                </fieldset>
            </div>
        </section>

        {{-- TOMBOL AKSI --}}
        <div class="flex flex-col-reverse justify-end gap-3 sm:flex-row">
            <a href="{{ $returnUrl }}" class="inline-flex min-h-[44px] items-center justify-center rounded-xl border border-white/80 bg-white/55 px-6 text-sm font-semibold text-[#142230] backdrop-blur-xl transition hover:bg-white/85 dark:border-white/15 dark:bg-white/[.06] dark:text-[#E5ECE8] dark:hover:bg-white/[.12] dark:hover:text-white">Batal</a>
            <button type="submit" class="inline-flex min-h-[44px] items-center justify-center gap-2 rounded-xl border border-white/40 bg-[linear-gradient(135deg,rgba(20,78,66,.92),rgba(12,55,48,.86))] px-6 text-sm font-semibold text-white shadow-[0_8px_20px_rgba(18,59,53,.2),inset_0_1px_0_rgba(255,255,255,.28)] backdrop-blur-xl transition hover:-translate-y-0.5 hover:shadow-[0_12px_26px_rgba(18,59,53,.28)] active:scale-[.98] dark:border-white/15 dark:bg-[linear-gradient(135deg,rgba(38,108,90,.88),rgba(18,68,58,.82))]">
                <i class="fa-regular fa-floppy-disk" aria-hidden="true"></i>
                Simpan Perubahan
            </button>
        </div>
    </form>
</div>

@endsection
