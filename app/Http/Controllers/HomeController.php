<?php

namespace App\Http\Controllers;

use App\Models\Package;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\File;

class HomeController extends Controller
{
    public function index()
    {    $title = "Steelo Tours & Holidays | Home  ";

        $tourpackages =File::get(public_path('tours.json'));
        $tours = json_decode($tourpackages, true);

        $topDestinationsData = File::get(public_path('images.json'));
        $destination = json_decode($topDestinationsData, true);

        $selectedTourshome = Package::whereIn('id', [70, 62, 51])->get();
        //$selectedTourshome = collect($tours)->whereIn('id', [1, 6, 8])->values()->all();
        $topDestinations = $destination['topDestinations'];

        $packages =Package::latest()->get();

        return view('royalwingsviews.index', compact('tours','selectedTourshome','topDestinations','packages')) ->with('title', $title);

     
    }
    public function terms()
    { $title = "Steelo Tours & Holidays | Terms & Conditions  ";
        return view('royalwingsviews.termsandconditions')->with('title', $title);
    }

    

}
