@php
    $isAdmin = auth()->check() && auth()->user()?->role === 'admin';
    $customMessage = isset($exception) ? trim((string) $exception->getMessage()) : '';
    $description = $customMessage !== '' && $customMessage !== 'Forbidden'
        ? $customMessage
        : ($isAdmin
            ? 'Halaman ini hanya tersedia untuk akun wisatawan. Silakan kembali ke Dashboard Admin untuk mengelola data DenpasarTrip.'
            : 'Maaf, kamu tidak memiliki izin untuk mengakses halaman ini. Pastikan kamu masuk dengan akun yang sesuai.');
@endphp
@include('errors.glass', [
    'code' => '403',
    'label' => 'Forbidden',
    'pageTitle' => 'Akses Ditolak',
    'titleLead' => 'Akses',
    'titleAccent' => 'Ditolak',
    'icon' => 'fa-shield-halved',
    'description' => $description,
])
