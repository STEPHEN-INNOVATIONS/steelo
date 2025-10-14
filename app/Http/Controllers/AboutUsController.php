<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class AboutUsController extends Controller
{
    public function index()
    {    $title = "Steelo Tours & Holidays. | About Us  ";
        return view('royalwingsviews.aboutus')->with('title', $title);
    }
}
