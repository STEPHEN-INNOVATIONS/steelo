<?php

namespace App\Http\Controllers;

use App\Models\Package;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\File;

class Packagescontroller extends Controller
{
    public function index()
    {  $title = "Steelo Tours & Holidays| Packages  "; 
        $tourpackages = File::get(public_path('tours.json'));
        $tours = json_decode($tourpackages, true);
        $packages =Package::latest()->get();
         
        

       
        return view('royalwingsviews.packages', compact('tours','packages'))->with('title', $title); 

        
    }
}

