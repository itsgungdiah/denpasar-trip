@if ($paginator->hasPages())
    <nav role="navigation" aria-label="{{ __('Pagination Navigation') }}" class="flex flex-wrap items-center justify-between gap-3 w-full">
        <div class="flex flex-1 items-center justify-between gap-2 sm:hidden">
            @if ($paginator->onFirstPage())
                <span class="inline-flex min-h-9 cursor-not-allowed items-center gap-1.5 rounded-full border border-white/60 bg-white/35 px-4 text-xs font-semibold text-[#7A8486] opacity-55 backdrop-blur-xl dark:border-white/10 dark:bg-white/[.04] dark:text-[#8E9B96]">
                    <svg class="h-3.5 w-3.5" viewBox="0 0 20 20" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="m12.5 5-5 5 5 5"/></svg>
                    Sebelumnya
                </span>
            @else
                <a href="{{ $paginator->previousPageUrl() }}" rel="prev" class="inline-flex min-h-9 items-center gap-1.5 rounded-full border border-white/80 bg-[linear-gradient(145deg,rgba(255,255,255,.82),rgba(248,246,241,.62))] px-4 text-xs font-semibold text-[#142230] shadow-[0_6px_16px_rgba(24,38,44,.08),inset_0_1px_0_rgba(255,255,255,.95)] backdrop-blur-xl transition duration-200 hover:-translate-y-0.5 hover:bg-white/95 active:scale-[.97] dark:border-white/15 dark:bg-[linear-gradient(145deg,rgba(34,56,51,.84),rgba(20,35,32,.76))] dark:text-[#F5F2EB] dark:shadow-[0_6px_16px_rgba(0,0,0,.24),inset_0_1px_0_rgba(255,255,255,.1)]">
                    <svg class="h-3.5 w-3.5" viewBox="0 0 20 20" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="m12.5 5-5 5 5 5"/></svg>
                    Sebelumnya
                </a>
            @endif

            <span class="text-[11px] font-medium text-[#5E686B] dark:text-[#C5CBC8]">
                Hal {{ $paginator->currentPage() }} / {{ $paginator->lastPage() }}
            </span>

            @if ($paginator->hasMorePages())
                <a href="{{ $paginator->nextPageUrl() }}" rel="next" class="inline-flex min-h-9 items-center gap-1.5 rounded-full border border-white/80 bg-[linear-gradient(145deg,rgba(255,255,255,.82),rgba(248,246,241,.62))] px-4 text-xs font-semibold text-[#142230] shadow-[0_6px_16px_rgba(24,38,44,.08),inset_0_1px_0_rgba(255,255,255,.95)] backdrop-blur-xl transition duration-200 hover:-translate-y-0.5 hover:bg-white/95 active:scale-[.97] dark:border-white/15 dark:bg-[linear-gradient(145deg,rgba(34,56,51,.84),rgba(20,35,32,.76))] dark:text-[#F5F2EB] dark:shadow-[0_6px_16px_rgba(0,0,0,.24),inset_0_1px_0_rgba(255,255,255,.1)]">
                    Berikutnya
                    <svg class="h-3.5 w-3.5" viewBox="0 0 20 20" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="m7.5 5 5 5-5 5"/></svg>
                </a>
            @else
                <span class="inline-flex min-h-9 cursor-not-allowed items-center gap-1.5 rounded-full border border-white/60 bg-white/35 px-4 text-xs font-semibold text-[#7A8486] opacity-55 backdrop-blur-xl dark:border-white/10 dark:bg-white/[.04] dark:text-[#8E9B96]">
                    Berikutnya
                    <svg class="h-3.5 w-3.5" viewBox="0 0 20 20" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="m7.5 5 5 5-5 5"/></svg>
                </span>
            @endif
        </div>

        <div class="hidden sm:flex sm:flex-1 sm:flex-wrap sm:items-center sm:justify-between sm:gap-4">
            <div>
                <p class="m-0 text-xs text-[#596469] dark:text-[#C5CBC8]">
                    Menampilkan
                    @if ($paginator->firstItem())
                        <span class="font-semibold text-[#142230] dark:text-[#F5F2EB]">{{ $paginator->firstItem() }}</span>
                        –
                        <span class="font-semibold text-[#142230] dark:text-[#F5F2EB]">{{ $paginator->lastItem() }}</span>
                    @else
                        {{ $paginator->count() }}
                    @endif
                    dari
                    <span class="font-semibold text-[#142230] dark:text-[#F5F2EB]">{{ $paginator->total() }}</span>
                    hasil
                </p>
            </div>

            <div>
                <span class="inline-flex items-center gap-1.5 rounded-full border border-white/75 bg-[linear-gradient(145deg,rgba(255,255,255,.65),rgba(248,246,241,.42))] p-1 shadow-[0_10px_28px_rgba(24,38,44,.08),inset_0_1px_0_rgba(255,255,255,.92)] backdrop-blur-2xl dark:border-white/12 dark:bg-[linear-gradient(145deg,rgba(26,45,41,.78),rgba(16,30,28,.7))] dark:shadow-[0_12px_30px_rgba(0,0,0,.28),inset_0_1px_0_rgba(255,255,255,.08)]">
                    {{-- Previous Page Link --}}
                    @if ($paginator->onFirstPage())
                        <span aria-disabled="true" aria-label="{{ __('pagination.previous') }}" class="grid h-8 w-8 cursor-not-allowed place-items-center rounded-full text-[#8B9496] opacity-45 dark:text-[#7E8F89]">
                            <svg class="h-4 w-4" fill="currentColor" viewBox="0 0 20 20" aria-hidden="true">
                                <path fill-rule="evenodd" d="M12.707 5.293a1 1 0 010 1.414L9.414 10l3.293 3.293a1 1 0 01-1.414 1.414l-4-4a1 1 0 010-1.414l4-4a1 1 0 011.414 0z" clip-rule="evenodd" />
                            </svg>
                        </span>
                    @else
                        <a href="{{ $paginator->previousPageUrl() }}" rel="prev" aria-label="{{ __('pagination.previous') }}" class="grid h-8 w-8 place-items-center rounded-full text-[#123B35] transition duration-200 hover:bg-white/80 hover:shadow-[0_4px_12px_rgba(20,34,48,.08)] active:scale-95 dark:text-[#C5E3D9] dark:hover:bg-white/12 dark:hover:text-white">
                            <svg class="h-4 w-4" fill="currentColor" viewBox="0 0 20 20" aria-hidden="true">
                                <path fill-rule="evenodd" d="M12.707 5.293a1 1 0 010 1.414L9.414 10l3.293 3.293a1 1 0 01-1.414 1.414l-4-4a1 1 0 010-1.414l4-4a1 1 0 011.414 0z" clip-rule="evenodd" />
                            </svg>
                        </a>
                    @endif

                    {{-- Pagination Elements --}}
                    @foreach ($elements as $element)
                        @if (is_string($element))
                            <span aria-disabled="true" class="grid h-8 min-w-8 place-items-center px-1.5 text-xs font-semibold text-[#7A8486] dark:text-[#98A6A1]">{{ $element }}</span>
                        @endif

                        @if (is_array($element))
                            @foreach ($element as $page => $url)
                                @if ($page == $paginator->currentPage())
                                    <span aria-current="page" class="grid h-8 min-w-8 place-items-center rounded-full border border-white/40 bg-[linear-gradient(135deg,rgba(18,59,53,.95),rgba(10,75,62,.86))] px-2.5 text-xs font-bold text-white shadow-[0_6px_16px_rgba(14,59,49,.24),inset_0_1px_0_rgba(255,255,255,.32)] dark:border-white/20 dark:bg-[linear-gradient(135deg,rgba(38,108,90,.92),rgba(18,68,58,.86))]">{{ $page }}</span>
                                @else
                                    <a href="{{ $url }}" aria-label="{{ __('Go to page :page', ['page' => $page]) }}" class="grid h-8 min-w-8 place-items-center rounded-full px-2.5 text-xs font-semibold text-[#293640] transition duration-200 hover:-translate-y-px hover:bg-white/85 hover:text-[#123B35] hover:shadow-[0_4px_12px_rgba(20,34,48,.08)] active:scale-95 dark:text-[#D9E2DE] dark:hover:bg-white/12 dark:hover:text-white">{{ $page }}</a>
                                @endif
                            @endforeach
                        @endif
                    @endforeach

                    {{-- Next Page Link --}}
                    @if ($paginator->hasMorePages())
                        <a href="{{ $paginator->nextPageUrl() }}" rel="next" aria-label="{{ __('pagination.next') }}" class="grid h-8 w-8 place-items-center rounded-full text-[#123B35] transition duration-200 hover:bg-white/80 hover:shadow-[0_4px_12px_rgba(20,34,48,.08)] active:scale-95 dark:text-[#C5E3D9] dark:hover:bg-white/12 dark:hover:text-white">
                            <svg class="h-4 w-4" fill="currentColor" viewBox="0 0 20 20" aria-hidden="true">
                                <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
                            </svg>
                        </a>
                    @else
                        <span aria-disabled="true" aria-label="{{ __('pagination.next') }}" class="grid h-8 w-8 cursor-not-allowed place-items-center rounded-full text-[#8B9496] opacity-45 dark:text-[#7E8F89]">
                            <svg class="h-4 w-4" fill="currentColor" viewBox="0 0 20 20" aria-hidden="true">
                                <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
                            </svg>
                        </span>
                    @endif
                </span>
            </div>
        </div>
    </nav>
@endif
