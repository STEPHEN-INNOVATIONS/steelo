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
        $package = Package::all();



        $cities = [
            'Ampara', 'Anuradhapura', 'Avissawella', 'Badulla', 'Bandarawela', 'Batticaloa', 
            'Beruwala', 'Chavakachcheri', 'Chilaw', 'Colombo', 'Dambulla', 'Dickoya', 
            'Embilipitiya', 'Ella', 'Galle', 'Gampaha', 'Hambantota', 'Haputale', 'Hikkaduwa', 
            'Habarana', 'Hatton', 'Jaffna', 'Kalmunai', 'Kalutara', 'Kandy', 'Kegalle', 
            'Kilinochchi', 'Kurunegala', 'Mannar', 'Matale', 'Matara', 'Monaragala', 
            'Mullaitivu', 'Negombo', 'Nuwara Eliya', 'Panadura', 'Point Pedro', 'Polonnaruwa', 
            'Puttalam', 'Ratnapura', 'Tangalle', 'Talawakelle', 'Trincomalee', 'Vavuniya', 
            'Weligama', 'Weeraketiya', 'Wennappuwa', 'Yatinuwara', 'Alawwa', 'Ambalangoda', 
            'Bentota', 'Eheliyagoda', 'Hatton', 'Ingiriya', 'Kadawatha', 'Kalawana', 
            'Kataragama', 'Madampe', 'Mahiyanganaya', 'Maskeliya', 'Matugama', 'Meegahatenna', 
            'Minuwangoda', 'Moraragala', 'Nawalapitiya', 'Nikaweratiya', 'Padukka', 
            'Paranthan', 'Pelmadulla', 'Polgahawela', 'Puliyankulam', 'Samanthurai', 'Talawa', 
            'Tangalle', 'Thambuththegama', 'Thalawakele', 'Udupiddy', 'Valachchenai', 'Wattegama'
        ];

        return view('royalwingsviews.index', compact('tours','selectedTourshome','topDestinations','packages','cities','package')) ->with('title', $title);

     
    }
    public function terms()
    { $title = "Steelo Tours & Holidays | Terms & Conditions  ";
        return view('royalwingsviews.termsandconditions')->with('title', $title);
    }
  

    

}
