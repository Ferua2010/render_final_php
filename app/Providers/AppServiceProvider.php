<?php

namespace App\Providers;

use Illuminate\Pagination\Paginator;
use Illuminate\Support\Facades\URL;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        //
    }

    public function boot(): void
    {
        // View de paginação simples (sem depender de Tailwind/Bootstrap).
        Paginator::defaultView('vendor.pagination.simple');

        // Em produção (Render) todos os links/assets saem em HTTPS.
        if ($this->app->environment('production')) {
            URL::forceScheme('https');
        }
    }
}
