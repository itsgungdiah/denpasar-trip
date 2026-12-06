<?php

namespace App\Providers;

use Illuminate\Support\Facades\URL;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
/*  public function boot(): void
{
    $appUrl = config('app.url');

    if (str_contains($appUrl, 'devtunnels.ms')) {
        URL::forceRootUrl($appUrl);
        URL::forceScheme('https');
    }
} */
    
    public function register(): void
    {
        //
    }

}
