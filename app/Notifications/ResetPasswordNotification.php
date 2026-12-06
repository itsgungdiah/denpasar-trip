<?php

namespace App\Notifications;

use Illuminate\Auth\Notifications\ResetPassword;
use Illuminate\Notifications\Messages\MailMessage;

class ResetPasswordNotification extends ResetPassword
{
    public function toMail($notifiable): MailMessage
    {
        $url = url(route('password.reset', [
            'token' => $this->token,
            'email' => $notifiable->getEmailForPasswordReset(),
        ], false));

        $expireMinutes = config('auth.passwords.' . config('auth.defaults.passwords') . '.expire', 60);

        return (new MailMessage)
            ->subject('Reset Password Akun DenpasarTrip')
            ->greeting('Halo, ' . ($notifiable->name ?: 'Wisatawan') . '!')
            ->line('Kami menerima permintaan untuk mengatur ulang password akun DenpasarTrip Anda.')
            ->action('Reset Password', $url)
            ->line("Tautan reset password ini hanya berlaku selama {$expireMinutes} menit.")
            ->line('Jika Anda tidak merasa meminta reset password, abaikan email ini. Akun Anda tetap aman.')
            ->salutation("Salam hangat,\nTim DenpasarTrip");
    }
}
