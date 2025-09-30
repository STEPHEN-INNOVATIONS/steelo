<?php

namespace App\Http\Controllers;

use App\Helpers\ActivityLog;
use App\Models\Royalwingsbooking;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class RoyalwingsbookingController extends Controller
{
    
    public function bookings()
    {
        $bookings = Royalwingsbooking::orderBy('created_at', 'desc')->get();
        return $bookings;
    }
    public function updateBooking(Request $request)
   {
    $request->validate([
        'first_name' => 'required|string|max:255',
        'last_name' => 'required|string|max:255',
        'email' => 'required|email',
        'phone' => 'required|string|max:20',
    ]);

    $id = $request->id;

    try {
        $booking = [
            'title' => $request->title,
            'first_name' => $request->first_name,
            'last_name' => $request->last_name,
            'email' => $request->email,
            'phone' => $request->phone,
            'gender' => $request->gender,
            'dob' => $request->dob,
            'destination' => $request->destination,
            'city' => $request->city,
            'address1' => $request->address1,
            'address2' => $request->address2,
            'packages' => $request->packages,
            
        ];

        $save_result = Royalwingsbooking::where('id', $id)->update($booking);

        if ($save_result) {
            ActivityLog::createActivity(Auth::user()->id, 'Booking record was updated');
            return response()->json(['message' => 'Booking details updated successfully'], 200);
        } else {
            return response()->json(['message' => 'Failed to update booking'], 400);
        }
        } catch (\Exception $e) {
        return response()->json(['message' => 'Server error', 'error' => $e->getMessage()], 500);
        }
    }
    

    public function deleteBooking(Request $request)
{
    $request->validate([
        'id' => 'required|integer|exists:royalwingsbookings,id',
    ]);

    try {
        $deleted = Royalwingsbooking::where('id', $request->id)->delete();

        if ($deleted) {
            ActivityLog::createActivity(Auth::user()->id, 'Booking record deleted');
            return response()->json(['message' => 'Booking deleted successfully'], 200);
        } else {
            return response()->json(['message' => 'Failed to delete booking'], 400);
        }
    } catch (\Exception $e) {
        return response()->json(['message' => 'Server error', 'error' => $e->getMessage()], 500);
    }
}


    
    
}
