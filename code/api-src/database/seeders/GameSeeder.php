<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Game;

class GameSeeder extends Seeder
{
    public function run(): void
    {
        $games = [
            ['title' => 'Red Dead Redemption 2', 'genre' => 'Action', 'platform' => 'PS4', 'rating' => 'M', 'release_year' => 2018],
            ['title' => 'Skyrim', 'genre' => 'RPG', 'platform' => 'PC', 'rating' => 'M', 'release_year' => 2011],
            ['title' => 'Minecraft', 'genre' => 'Sandbox', 'platform' => 'PC', 'rating' => 'E10+', 'release_year' => 2011],
            ['title' => 'God of War Ragnarok', 'genre' => 'Action', 'platform' => 'PS5', 'rating' => 'M', 'release_year' => 2022],
            ['title' => 'Halo Infinite', 'genre' => 'Shooter', 'platform' => 'Xbox', 'rating' => 'T', 'release_year' => 2021],
        ];

        foreach ($games as $game) {
            Game::firstOrCreate(['title' => $game['title']], $game);
        }
    }
}
