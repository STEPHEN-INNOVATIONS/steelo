<?php

namespace App\Http\Controllers;

use App\Helpers\ActivityLog;
use App\Models\Booking;
use App\Models\Package;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\File;



class BookingController extends Controller
{
    public function index()
    {
     
      
    $title = "Steelo Tours & Holidays | Booking";

    // Fetch all packages from the packages table
    $packages = Package::all();

    return view('royalwingsviews.book', compact('title', 'packages'));
        
        
        
    }
    public function store(Request $request)
    {
        $validatedData = $request->validate([
            'title' => 'required|string|max:10',
            'first_name' => 'required|string|max:255',
            'last_name' => 'required|string|max:255',
            'email' => 'required|email|max:255',
            'phone' => 'required|string|max:15',
            'gender' => 'required|string',
            'dob' => 'required|date',
            'destination' => 'required|string|max:255',
            'city' => 'required|string|max:255',
            'address1' => 'required|string|max:255',
            'address2' => 'nullable|string|max:255',
            'packages' => 'required|string|max:255'
        ]);
    
        // Store booking
        $booking = Booking::create($validatedData);
    
        if ($booking) {
            ActivityLog::createActivity(Auth::user()->id, 'New Booking Added');
            return redirect('/')->with('success', 'Booking created successfully!');
        } else {
            return redirect()->back()->with('error', 'There was an error submitting your booking.');
        }
        
    } 

    
}
