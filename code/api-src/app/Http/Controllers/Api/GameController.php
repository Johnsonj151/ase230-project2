<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Game;
use Illuminate\Http\Request;

class GameController extends Controller
{
    public function index()
    {
        return response()->json(Game::all());
    }

    public function show($id)
    {
        return response()->json(Game::findOrFail($id));
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'title' => 'required|string|max:255',
            'genre' => 'required|string|max:255',
            'platform' => 'required|string|max:255',
            'rating' => 'required|string|max:10',
            'release_year' => 'required|integer|min:1950|max:2100'
        ]);

        return response()->json(Game::create($data), 201);
    }

    public function update(Request $request, $id)
    {
        $game = Game::findOrFail($id);

        $data = $request->validate([
            'title' => 'sometimes|required|string|max:255',
            'genre' => 'sometimes|required|string|max:255',
            'platform' => 'sometimes|required|string|max:255',
            'rating' => 'sometimes|required|string|max:10',
            'release_year' => 'sometimes|required|integer|min:1950|max:2100'
        ]);

        $game->update($data);

        return response()->json($game);
    }

    public function destroy($id)
    {
        Game::findOrFail($id)->delete();

        return response()->json(['message' => 'Game deleted']);
    }

    public function genre($genre)
    {
        return response()->json(Game::where('genre', $genre)->get());
    }

    public function platform($platform)
    {
        return response()->json(Game::where('platform', $platform)->get());
    }

    public function rating($rating)
    {
        return response()->json(Game::where('rating', $rating)->get());
    }

    public function search($title)
    {
        return response()->json(
            Game::where('title', 'like', '%' . $title . '%')->get()
        );
    }

    public function recent()
    {
        return response()->json(
            Game::latest()->orderByDesc('id')->take(5)->get()
        );
    }
}
