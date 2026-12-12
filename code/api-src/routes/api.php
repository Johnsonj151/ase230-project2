<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\GameController;
use App\Http\Controllers\Api\AuthController;

Route::get('/games', [GameController::class, 'index']);
Route::get('/games/recent', [GameController::class, 'recent']);
Route::get('/games/genre/{genre}', [GameController::class, 'genre']);
Route::get('/games/platform/{platform}', [GameController::class, 'platform']);
Route::get('/games/rating/{rating}', [GameController::class, 'rating']);
Route::get('/games/search/{title}', [GameController::class, 'search']);
Route::get('/games/{id}', [GameController::class, 'show'])->whereNumber('id');

Route::post('/login', [AuthController::class, 'login']);

Route::middleware('auth:sanctum')->group(function () {
    Route::post('/games', [GameController::class, 'store']);
    Route::put('/games/{id}', [GameController::class, 'update'])->whereNumber('id');
    Route::delete('/games/{id}', [GameController::class, 'destroy'])->whereNumber('id');
    Route::post('/logout', [AuthController::class, 'logout']);
});
