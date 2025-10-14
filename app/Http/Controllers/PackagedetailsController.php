<?php

namespace App\Http\Controllers;

use App\Models\Package;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\File;

class PackagedetailsController extends Controller
{


public function index($id)
{
    $title = "Steelo Tours & Holidays | Package Details"; 

    $json = File::get(public_path('tours.json'));
    $tours = json_decode($json, true);

    $selectedTour = collect($tours)->firstWhere('id', (int) $id);

    if (!$selectedTour) {
        $dbTour = Package::find($id);

        if (!$dbTour) {
            abort(404, 'Tour not found');
        }

        $selectedTour = [
            'title' => $dbTour->title,
            'description' => $dbTour->description,
            'longdescription' => $dbTour->longdescription,
            'price' => $dbTour->price,
            'duration' => $dbTour->duration,
            'image' => 'storage/' . $dbTour->image, 
            'included' => $dbTour->include ? explode(',', $dbTour->include) : [],
            'nonincluded' => $dbTour->nonincludes ? explode(',', $dbTour->nonincludes) : [],
            'location' => $dbTour->locations ?? [],
            'mapsrc' => $dbTour->map_urls ?? ''
        ];
    }

    return view('royalwingsviews.tourpackagedetails', compact('selectedTour'))->with('title', $title); 
}


}

