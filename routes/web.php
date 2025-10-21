<?php


use App\Http\Controllers\Activities\ActivitiesController;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AppController;
use App\Http\Controllers\Admin\AdminController;
use App\Http\Controllers\HomeController;
use App\Http\Controllers\Organisation\OrganisationDetailsController;
use App\Http\Controllers\AboutUsController;
use App\Http\Controllers\BookingController;
use App\Http\Controllers\ContactController;
use App\Http\Controllers\PackageController;
use App\Http\Controllers\PackagedetailsController;
use App\Http\Controllers\Packagescontroller;
use App\Http\Controllers\RoyalwingsbookingController;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/

//Redirect routes
Route::get('/admin', function () {
    return redirect(route('dashboard'));
});

Route::get('/scan-qr', function () {
    return redirect(route('dashboard'));
});

Route::get('/admin/create', function () {
    return redirect(route('dashboard'));
});

Route::get('/admin/view', function () {
    return redirect(route('dashboard'));
});

Route::get('/profile', function () {
    return redirect(route('dashboard'));
});

//Auth routes
Auth::routes(['register' => false]);



//Dashboard
Route::get('/dashboard', [AppController::class, 'index'])->name('dashboard');


//All the backend routes will be defined here...
Route::prefix('/admin')->name('admin.')->group(function () {

    //admin user related routes
    Route::get('/fetch/admin', [AdminController::class, 'index']);
    Route::post('/create/admin', [AdminController::class, 'store']);
    Route::put('/update/admin', [AdminController::class, 'update']);
    Route::post('/destroy/admin', [AdminController::class, 'destroy']);
    Route::post('/filter/search-admin', [AdminController::class, 'searchAdmins']);

    Route::get('/fetch/user-counts', [AdminController::class, 'getUserCounts']);


    //Routes related to organisations
    Route::get('/fetch/organisations', [OrganisationDetailsController::class, 'index']);
    Route::put('/update/profile', [OrganisationDetailsController::class, 'update']);

 
    //Route related to activity logs
    Route::get('/fetch/activities', [ActivitiesController::class, 'fetchActivities']);
    Route::get('/fetch/mail-logs', [ActivitiesController::class, 'fetchMailLogs']);

    Route::get('/fetch/bookings', [RoyalwingsbookingController::class, 'bookings']);
    Route::post('/bookings/{id}/update-status', [RoyalwingsbookingController::class, 'updateStatus']);
    Route::post('/destroy/booking', [RoyalwingsbookingController::class, 'deleteBooking']);
    Route::post('/update/booking', [RoyalwingsbookingController::class, 'updateBooking']);
    Route::get('/bookings', [RoyalwingsbookingController::class, 'bookings']);

    Route::post('/packages', [PackageController::class, 'store']);
    
    Route::get('/packages', [PackageController::class, 'index']);         // GET all packages
    Route::get('/packages/{id}', [PackageController::class, 'show']);     // GET single package
    Route::put('/packages/{id}', [PackageController::class, 'update']);   // UPDATE package
    Route::delete('/packages/{id}', [PackageController::class, 'destroy']); // DELETE package



});
    Route::get('/', [HomeController::class, 'index']);
    Route::get('/aboutus', [AboutUsController::class, 'index'])->name('aboutus');
    Route::get('/tourpackages', [Packagescontroller::class, 'index']);
    Route::get('/tourpackage/{id}', [PackagedetailsController::class, 'index'])->name('tourpackage');
    Route::get('/contactus', [ContactController::class, 'index']);
    Route::get('/terms', [HomeController::class, 'terms']);


    Route::get('/booking', [BookingController::class, 'index']);
    Route::post('/booking/store', [BookingController::class, 'store'])->name('booking.store');
    Route::get('/select-city', [HomeController::class, 'showForm'])->name('select.city');




