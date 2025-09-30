<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class RoyalWingsBooking extends Model
{
    use HasFactory;
    protected $table = 'royalwingsbookings';

    protected $fillable = [
        'title',
        'first_name',
        'last_name',
        'email',
        'phone',
        'gender',
        'dob',
        'destination',
        'city',
        'address1',
        'address2',
        'packages',
    ];
}
