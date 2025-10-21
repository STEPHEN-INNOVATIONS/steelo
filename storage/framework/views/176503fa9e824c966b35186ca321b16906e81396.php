<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="zxx">


<?php $__env->startSection('title', $title); ?>
<?php $__env->startSection('content'); ?>
<body>

<div class="banner trending overflow-hidden">
    <div class="banner-main">
        <div class="row banner-slider">

            <?php $__currentLoopData = $tours; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $details): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
            <div class="col-lg-4 p-0">
                <div class="trend-item1 box-shadow bg-white text-center">
                    <div class="trend-image position-relative">
                        <div style="width: 100%; height: 300px; overflow: hidden; border-radius: 10px;">
                            <img src="<?php echo e(asset($details['image'])); ?>" alt="image" style="width: 100%; height: 100%; object-fit: cover;">
                        </div>
                        

                        <div class="trend-content1 px-4  top-50 bottom-inherit translatey-50">
    
                            <h2 class="mb-1 white"><a href="/tourpackages" class="white"><?php echo e($details['title']); ?></a></h2>
                           
                            <div class="entry-meta text-center">
                               
                                <div class="entry-author">
                                    <i class="icon-calendar white"></i>
                                    <span class="fw-bold white"> <?php echo e($details['duration']); ?> Tours</span>
                                </div>
                            </div>
                        </div>
                        <div class="overlay"></div>
                    </div>
                </div>
            </div>
            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
            <?php $__currentLoopData = $packages; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $details): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
    <div class="col-lg-4 p-0">
        <div class="trend-item1 box-shadow bg-white text-center">
            <div class="trend-image position-relative">
                <div style="width: 100%; height: 500px; overflow: hidden; border-radius: 10px;">
                    <img src="<?php echo e(asset('storage/' . $details->image)); ?>" alt="image" style="width: 100%; height: 100%; object-fit: cover;">
                </div>                
                <div class="trend-content1 px-4 top-50 bottom-inherit translatey-50">
                    <h2 class="mb-1 white"><a href="/tourpackage/<?php echo e($details->id); ?>" class="white"><?php echo e($details->title); ?></a></h2>
                    <div class="entry-meta text-center">
                       
                        <div class="entry-author">
                            <i class="icon-calendar white"></i>
                            <span class="fw-bold white"> <?php echo e($details->duration); ?> Tours</span>
                        </div>
                    </div>
                </div>
                <div class="overlay"></div>
            </div>
        </div>
    </div>
<?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
           
        </div>
    </div>
</div>
<!-- banner ends -->

<!-- form main starts -->
<div>
<form action="#" method="GET" class="form-main">
   <div class="section-shape section-shape1 top-0" style="background-image: url('<?php echo e(asset('royalwin/images/shape8.png')); ?>');"></div>
     <div class="container">
       <div class="row align-items-center form-content rounded position-relative ms-5 me-5">
            <div class="col-lg-2 p-0">
                <h4 class="form-title1 text-center p-4 py-5 white bg-theme mb-0 rounded-start d-lg-flex align-items-center"><i class="icon-location-pin fs-1 me-1"></i> Find Your Holidays</h4>
            </div>
            <div class="col-lg-10 px-4">
                <div class="form-content-in d-lg-flex align-items-center">
                    <div class="form-group me-2">
                        <div class="input-box">
                            <input type="text" id="cityInput" name="destination" placeholder="Enter city name" class="form-control">
                            <div id="cityList" class="list-group position-absolute w-100" style="z-index:9999; max-height:200px; overflow-y:auto;"></div>
                        </div>
                                                 
                    </div>
                    <div class="form-group me-2">
                        <div class="input-box">
                            <input type="date" name="date">
                        </div>                            
                    </div>
                    
                    <div class="form-group me-2">
                        <div class="input-box">
                            <select class="niceSelect" name="title">
                                <option value="">Tour Name</option>
                                <?php $__currentLoopData = $packages; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $package): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                                    <option value="<?php echo e($package->title); ?>"><?php echo e($package->title); ?></option>
                                <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                            </select>
                        </div>                             
                    </div>
                    
                    <div class="form-group mb-0 text-center">
                        <a href="/booking" class="nir-btn w-100"><i class="fa fa-search mr-2"></i> Search Now</a>
                    </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- form main ends -->

<!-- about-us starts -->
<section class="about-us pb-6" style="background-image: url('<?php echo e(asset('royalwin/images/shape4.png')); ?>'); background-position:center;">
    <div class="container">
        
        <div class="section-title mb-6 w-50 mx-auto text-center">
            <h2 class="mb-1">Why <span class="theme">Choose Us for Your Next Adventure?</span></h2> 
            <p>Enjoy personalized trips, offbeat places, expert planning, and the trusted care of seasoned professionals.</p>
        </div>

        <!-- why us starts -->
        <div class="why-us">
            <div class="why-us-box">
                <div class="row">
                    <div class="col-lg-3 col-md-6 col-sm-6 mb-4">
                        <div class="why-us-item p-5 pt-6 pb-6 border rounded bg-white">
                            <div class="why-us-content">
                                <div class="why-us-icon mb-1">
                                    <i class="icon-flag theme"></i>
                                </div>
                                <h4>Personalized Journeys</h4>
                                <p class="mb-2">Each journey is designed to match your pace, interests, and travel dreams perfectly
                                </p>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-3 col-md-6 col-sm-6 mb-4">
                        <div class="why-us-item p-5 pt-6 pb-6 border rounded bg-white">
                            <div class="why-us-content">
                                <div class="why-us-icon mb-1">
                                    <i class="icon-location-pin theme"></i>
                                </div>
                                <h4>Handpicked Destinations</h4>
                                <p class="mb-2">Discover hidden gems beyond the usual sights for a truly unforgettable travel experience.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6 col-sm-6 mb-4">
                        <div class="why-us-item p-5 pt-6 pb-6 border rounded bg-white">
                            <div class="why-us-content">
                                <div class="why-us-icon mb-1">
                                    <i class="icon-directions theme"></i>
                                </div>
                                <h4>Effortless Travel Experience</h4>
                                <p class="mb-2">Expert help, safe rides, and support—explore freely with total peace of mind.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6 col-sm-6 mb-4">
                        <div class="why-us-item p-5 pt-6 pb-6 border rounded bg-white">
                            <div class="why-us-content">
                                <div class="why-us-icon mb-1">
                                    <i class="icon-compass theme"></i>
                                </div>
                                <h4>Proven & Reliable Service</h4>
                                <p class="mb-2">Countless happy travelers trust us for safe journeys, making us your reliable partner.</p>

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- why us ends -->
    </div>
    <div class="white-overlay"></div>
</section>
<!-- about-us ends -->

<!-- top Destination starts -->
<section class="trending pb-0 pt-0" style="background-image: url('<?php echo e(asset('royalwin/images/shape-1.png')); ?>'); background-position: center;">
    <div class="container">
        <div class="section-title mb-6 w-50 mx-auto text-center">
            <h4 class="mb-1 theme1">Top Destinations</h4>
            <h2 class="mb-1">Explore <span class="theme">Top Destinations</span></h2>
            <p>Journey through timeless cities, serene lakes, and lush hills in Sri Lanka’s top destinations.</p>
        </div>
        <div class="row align-items-center">
           
            <?php
            $largeItem = collect($topDestinations)->firstWhere('type', 'large');
            $smallItems = collect($topDestinations)->where('type', 'small')->values();
            ?>

            <?php if($largeItem): ?>
            <div class="col-lg-5 mb-4">
                <div class="trend-item1">
                    <div class="trend-image position-relative rounded">
                        <img src="<?php echo e(asset($largeItem['image'])); ?>" alt="image">
                        <div class="trend-content d-flex align-items-center justify-content-between position-absolute bottom-0 p-4 w-100 z-index">
                            <div class="trend-content-title">
                                <h5 class="mb-0 theme"><?php echo e($largeItem['location']); ?></h5>
                                <h3 class="mb-0 white"><?php echo e($largeItem['title']); ?></h3>
                            </div>
                        </div>
                        <div class="color-overlay"></div>
                    </div>
                </div>
            </div>
            <?php endif; ?>

            <div class="col-lg-7">
                <div class="row">
                    <?php $__currentLoopData = $smallItems; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $item): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                    <div class="col-lg-6 col-md-6 col-sm-6 mb-4">
                        <div class="trend-item1">
                            <div class="trend-image position-relative rounded">
                                <img src="<?php echo e(asset($item['image'])); ?>" alt="image">
                                <div class="trend-content d-flex align-items-center justify-content-between position-absolute bottom-0 p-4 w-100 z-index">
                                    <div class="trend-content-title">
                                        <h5 class="mb-0 theme"><?php echo e($item['location']); ?></h5>
                                        <h3 class="mb-0 white"><?php echo e($item['title']); ?></h3>
                                    </div>
                                </div>
                                <div class="color-overlay"></div>
                            </div>
                        </div>
                    </div>
                    <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>

                </div>
            </div>

        </div>
    </div>
</section>
<!-- top Destination ends -->

<!-- best tour Starts -->
<section class="trending pb-0">
    <div class="container">
        <div class="section-title text-center w-75 mx-auto mb-6">
            <h4 class="mb-1 theme1">Top Pick</h4>
            <h2 class="mb-1">Best <span class="theme">Tour Packages</span></h2>
            <p>Discover top-rated tours designed for your perfect travel escape.</p>
        </div>
        <div class="trend-box">
            <div class="row">

                <?php $__currentLoopData = $selectedTourshome; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $pickedpacks): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                <div class="col-lg-4 col-md-6 col-sm-6 mb-4">
                    <div class="trend-item rounded box-shadow">
                        <div class="trend-image position-relative">
                            <img src="<?php echo e(asset('storage/' . $pickedpacks->image)); ?>" alt="image" class="your-css-class">
                            <div class="color-overlay"></div>
                        </div>
                        <div class="trend-content p-4 pt-5 position-relative">
                            <div class="trend-meta bg-theme white px-3 py-2 rounded">
                                <div class="entry-author">
                                    <i class="icon-calendar"></i>
                                    <span class="fw-bold"> <?php echo e($pickedpacks->duration); ?> Tours</span>
                                </div>
                            </div>
                            <h3 class="mb-1">
                                <a href="<?php echo e(url('/tourpackage/' . $pickedpacks->id)); ?>"><?php echo e($pickedpacks->title); ?></a>
                            </h3>
                            <p class="border-b pb-2 mb-2"><?php echo e($pickedpacks->description); ?></p>
                            <div class="entry-meta">
                                <div class="entry-author d-flex align-items-center">
                                  
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
            

                <div class="col-lg-12 text-center">
                    <a href="/tourpackages" class="nir-btn">View All Packages</a>
                </div>
            </div>
        </div>    
    </div>
</section>

<section class="about-us pt-6" style="background-image: url('<?php echo e(asset('royalwin/images/background_pattern.png')); ?>'); background-position:bottom right;">
    <div class="container">
        <div class="about-image-box">
            <div class="row d-flex align-items-center justify-content-between">
                <div class="col-lg-6 ps-4">
                    <div class="about-content text-center text-lg-start">
                        <h4 class="theme d-inline-block mb-0">Get To Know Us</h4>
                        <h2 class="border-b mb-2 pb-1">Welcome to Steelo Tours & Holidays – Your Gateway to Unforgettable Journeys!</h2>
                        <p class="border-b mb-2 pb-2">Explore the world with Steelo Tours & Holidays We turn your travel dreams into reality with curated
                            packages for every budget . Looking for a holiday in Sri Lanka? From pristine beaches to lush tea plantations and vibrant
                            wildlife, we offer personalized itineraries for every traveler. Whether you seek adventure, relaxation, or culture,
                            we’ve got you covered.<br><br>Our global tours extend beyond Sri Lanka to stunning destinations worldwide. Luxury or 
                            budget, we tailor every journey to your desires<br> Let Steelo Tours & Holidays be your trusted travel partner. Your dream holiday awaits!</p>
                        <div class="about-listing">
                            <ul class="d-flex justify-content-between">
                                <li><i class="icon-location-pin theme"></i> Tour Guide</li>
                                <li><i class="icon-briefcase theme"></i> Friendly Price</li>
                                <li><i class="icon-folder theme"></i> Reliable Tour Package</li>
                            </ul>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 mb-4 pe-4">
                    <div class="about-image" style="animation:none; background:transparent;">
                        <img src="<?php echo e(asset('royalwin/images/travel.png')); ?>" alt="">
                    </div>
                </div>
                <div class="col-lg-12">
                  
                </div>
            </div>
        </div>
    </div>
    <div class="white-overlay"></div>
</section>
<!-- about-us ends -->



<!-- Discount action starts -->
<section class="discount-action pt-4" style="background-image: url('<?php echo e(asset('royalwin/images/section-bg1.png')); ?>'); background-position:center;">
    <div class="section-shape section-shape1 top-inherit bottom-0" style="background-image: url('<?php echo e(asset('royalwin/images/shape8.png')); ?>');"></div>
    <div class="container">
        <div class="call-banner rounded pt-10 pb-14">
            <div class="call-banner-inner w-75 mx-auto text-center px-5">
                <div class="trend-content-main">
                    <div class="trend-content mb-5 pb-2 px-5">
                        <h5 class="mb-1 theme">Love Where Your're Going</h5>
                        <h2><a href="detail-fullwidth.html">Explore Your Life, <span class="theme1"> Travel Where You Want!</span></a></h2>
                        <p>
                            Steelo Tours & Holidays , your dream getaway is just a step away. From relaxing beaches to thrilling adventures, we’ll take you wherever your heart desires — in comfort and style.
                        </p>
                    </div>
                
                </div>
            </div>
        </div>     
    </div>    
    <div class="white-overlay"></div>
</section>


<!-- footer ends -->

<!-- Back to top start -->
<div id="back-to-top">
    <a href="#"></a>
</div>
<!-- Back to top ends -->

<!-- search popup -->
<div id="search1">
    <button type="button" class="close">×</button>
    <form>
        <input type="search" value="" placeholder="type keyword(s) here" />
        <button type="submit" class="btn btn-primary">Search</button>
    </form>
</div>

<!-- login registration modal -->
<div class="modal fade log-reg" id="exampleModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-body">
        <div class="post-tabs">
            <!-- tab navs -->
            <ul class="nav nav-tabs nav-pills nav-fill" id="postsTab" role="tablist">
                <li class="nav-item" role="presentation">
                    <button aria-controls="login" aria-selected="false" class="nav-link active" data-bs-target="#login" data-bs-toggle="tab" id="login-tab" role="tab" type="button">Login</button>
                </li>
                <li class="nav-item" role="presentation">
                    <button aria-controls="register" aria-selected="true" class="nav-link" data-bs-target="#register" data-bs-toggle="tab" id="register-tab" role="tab" type="button">Register</button>
                </li>
            </ul>
            <!-- tab contents -->
            <div class="tab-content blog-full" id="postsTabContent">
                <!-- popular posts -->
                <div aria-labelledby="login-tab" class="tab-pane fade active show" id="login" role="tabpanel">
                    <div class="row">
                        <div class="col-lg-6">
                           <div class="blog-image rounded">
                            <a href="#" style="background-image: url('<?php echo e(asset('royalwin/images/trending/trending5.jpg')); ?>');"></a>
                            </div> 
                        </div>
                        <div class="col-lg-6">
                            <h4 class="text-center border-b pb-2">Login</h4>
                            <div class="log-reg-button d-flex align-items-center justify-content-between">
                                <button type="submit" class="btn btn-fb">
                                    <i class="fab fa-facebook"></i> Login with Facebook
                                </button>
                                <button type="submit" class="btn btn-google">
                                    <i class="fab fa-google"></i> Login with Google
                                </button>
                            </div>
                            <hr class="log-reg-hr position-relative my-4 overflow-visible">
                            <form method="post" action="#" name="contactform" id="contactform">
                                <div class="form-group mb-2">
                                    <input type="text" name="user_name" class="form-control" id="fname" placeholder="User Name or Email Address">
                                </div>
                                <div class="form-group mb-2">
                                    <input type="password" name="password_name" class="form-control" id="lpass" placeholder="Password">
                                </div>
                                <div class="form-group mb-2">
                                    <input type="checkbox" class="custom-control-input" id="exampleCheck">
                                    <label class="custom-control-label mb-0" for="exampleCheck1">Remember me</label>
                                    <a class="float-end" href="#">Lost your password?</a>
                                </div>
                                <div class="comment-btn mb-2 pb-2 text-center border-b">
                                    <input type="submit" class="nir-btn w-100" id="submit" value="Login">
                                </div>
                                <p class="text-center">Don't have an account? <a href="#" class="theme">Register</a></p>
                            </form>
                        </div>
                    </div>
                </div>
                <!-- Recent posts -->
                <div aria-labelledby="register-tab" class="tab-pane fade" id="register" role="tabpanel">
                    <div class="row">
                        <div class="col-lg-6">
                           <div class="blog-image rounded">
                            <a href="#" style="background-image: url('<?php echo e(asset('royalwin/images/trending/trending5.jpg')); ?>');"></a>
                            </div> 
                        </div>
                        <div class="col-lg-6">
                            <h4 class="text-center border-b pb-2">Register</h4>
                            <div class="log-reg-button d-flex align-items-center justify-content-between">
                                <button type="submit" class="btn btn-fb">
                                    <i class="fab fa-facebook"></i> Login with Facebook
                                </button>
                                <button type="submit" class="btn btn-google">
                                    <i class="fab fa-google"></i> Login with Google
                                </button>
                            </div>
                            <hr class="log-reg-hr position-relative my-4 overflow-visible">
                            <form method="post" action="#" name="contactform1" id="contactform1">
                                <div class="form-group mb-2">
                                    <input type="text" name="user_name" class="form-control" id="fname1" placeholder="User Name">
                                </div>
                                <div class="form-group mb-2">
                                    <input type="text" name="user_name" class="form-control" id="femail" placeholder="Email Address">
                                </div>
                                <div class="form-group mb-2">
                                    <input type="password" name="password_name" class="form-control" id="lpass1" placeholder="Password">
                                </div>
                                <div class="form-group mb-2">
                                    <input type="password" name="password_name" class="form-control" id="lrepass" placeholder="Re-enter Password">
                                </div>
                                <div class="form-group mb-2 d-flex">
                                    <input type="checkbox" class="custom-control-input" id="exampleCheck1">
                                    <label class="custom-control-label mb-0 ms-1 lh-1" for="exampleCheck1">I have read and accept the Terms and Privacy Policy?</label>
                                </div>
                                <div class="comment-btn mb-2 pb-2 text-center border-b">
                                    <input type="submit" class="nir-btn w-100" id="submit1" value="Register">
                                </div>
                                <p class="text-center">Already have an account? <a href="#" class="theme">Login</a></p>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
      </div>
    </div>
  </div>
</div>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    const cities = [
        'Ampara','Anuradhapura','Avissawella','Badulla','Bandarawela','Batticaloa',
        'Beruwala','Chavakachcheri','Chilaw','Colombo','Dambulla','Dickoya',
        'Embilipitiya','Ella','Galle','Gampaha','Hambantota','Haputale','Hikkaduwa',
        'Habarana','Hatton','Jaffna','Kalmunai','Kalutara','Kandy','Kegalle',
        'Kilinochchi','Kurunegala','Mannar','Matale','Matara','Monaragala',
        'Mullaitivu','Negombo','Nuwara Eliya','Panadura','Point Pedro','Polonnaruwa',
        'Puttalam','Ratnapura','Tangalle','Talawakelle','Trincomalee','Vavuniya',
        'Weligama','Weeraketiya','Wennappuwa','Yatinuwara','Alawwa','Ambalangoda',
        'Bentota','Eheliyagoda','Hatton','Ingiriya','Kadawatha','Kalawana',
        'Kataragama','Madampe','Mahiyanganaya','Maskeliya','Matugama','Meegahatenna',
        'Minuwangoda','Moraragala','Nawalapitiya','Nikaweratiya','Padukka',
        'Paranthan','Pelmadulla','Polgahawela','Puliyankulam','Samanthurai','Talawa',
        'Tangalle','Thambuththegama','Thalawakele','Udupiddy','Valachchenai','Wattegama'
    ];

    $(document).ready(function(){
        $('#cityInput').on('input', function() {
            const value = $(this).val().toLowerCase();
            let filtered = cities.filter(city => city.toLowerCase().includes(value));
            filtered.sort();

            let html = '';
            filtered.forEach(city => {
                html += `<a href="#" class="list-group-item list-group-item-action city-item">${city}</a>`;
            });
            $('#cityList').html(html);
        });

        $(document).on('click', '.city-item', function(e){
            e.preventDefault();
            $('#cityInput').val($(this).text());
            $('#cityList').html('');
        });

        $(document).click(function(e) {
            if(!$(e.target).closest('#cityInput, #cityList').length){
                $('#cityList').html('');
            }
        });
    });
</script>
</body>
<?php $__env->stopSection(); ?>

<?php echo $__env->make('royalwingsviews.layouts.app', \Illuminate\Support\Arr::except(get_defined_vars(), ['__data', '__path']))->render(); ?><?php /**PATH C:\Users\stefa\Desktop\steloo\eliora_tours\resources\views/royalwingsviews/index.blade.php ENDPATH**/ ?>