<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Package extends Model
{
    use HasFactory;
protected $fillable = [
    'id',
    'title',
    'price',
    'duration',
    'description',
    'longdescription',
    'image',
    'locations',
    'map_urls',
    'include',
    'nonincludes'
   
    
];
protected $casts = [
    'locations' => 'array',    
];
  
}
