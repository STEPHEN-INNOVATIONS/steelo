<?php

namespace App\Http\Controllers;

use App\Helpers\ActivityLog;
use App\Models\Package;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Storage;

class PackageController extends Controller
{
    public function store(Request $request)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'price' => 'required|numeric',
            'duration' => 'required|string|max:255',
            'description' => 'required|string',
            'longdescription' => 'nullable|string',  // will be JSON string from frontend
            'image' => 'required|image|mimes:jpeg,png,jpg,gif,svg|',
            'locations.*' => 'string|',
            'map_urls' => 'nullable|string',
        ]);
    
        if ($request->hasFile('image')) {
            $imagePath = $request->file('image')->store('images/packages', 'public');
        }
    
        $package = Package::create([
            'title' => $request->input('title'),
            'price' => $request->input('price'),
            'duration' => $request->input('duration'),
            'description' => $request->input('description'),
            // Save longdescription as JSON string directly
            'longdescription' => $request->input('longdescription'),
            'image' => isset($imagePath) ? $imagePath : null,
            'locations' => $request->input('locations', []), 
            'map_urls' => $request->map_urls,
            'include' => is_array($request->include) ? implode(',', $request->include) : '',
            'nonincludes' => is_array($request->nonincludes) ? implode(',', $request->nonincludes) : '',
        ]);
   
        ActivityLog::createActivity(Auth::user()->id, 'New Package Added');
        return response()->json($package, 201);
    }
    public function index()
    {
        return Package::all();
    }

    public function show($id)
    {
        return Package::findOrFail($id);
    }

    public function update(Request $request, $id)
    {
        $package = Package::findOrFail($id);
    
        $package->title = $request->input('title');
        $package->price = $request->input('price');
        $package->duration = $request->input('duration');
        $package->description = $request->input('description');
        // Assign longdescription JSON string directly
        $package->longdescription = $request->input('longdescription');

        $package->locations = json_decode($request->input('locations')); 
        $package->map_urls = $request->input('map_urls'); 

        $package->include = is_array($request->include) ? implode(',', $request->include) : implode(',', json_decode($request->input('include'), true));
        $package->nonincludes = is_array($request->nonincludes) ? implode(',', $request->nonincludes) : implode(',', json_decode($request->input('nonincludes'), true));
       
        if ($request->hasFile('image')) {
            $image = $request->file('image');
            $imagePath = $image->store('images/packages', 'public');
            $package->image = $imagePath;
        }
        ActivityLog::createActivity(Auth::user()->id, ' Package Updated');
        $package->save();
    
        return response()->json($package);
    }
    

    public function destroy($id)
    {
        $package = Package::findOrFail($id);
        $package->delete();
        ActivityLog::createActivity(Auth::user()->id, ' Booking Deleted');
        return response()->json(['message' => 'Package deleted successfully']);
    }
}
