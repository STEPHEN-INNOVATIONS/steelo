<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- Favicon -->
    <link rel="shortcut icon" type="image/x-icon" href="royalwin/images/favicon.png">

    <!-- Bootstrap core CSS -->
    <link href="royalwin/css/bootstrap.min.css" rel="stylesheet" type="text/css">
    <link href="royalwin/css/style.css" rel="stylesheet" type="text/css">
    <link href="royalwin/css/plugin.css" rel="stylesheet" type="text/css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.11.2/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <link rel="stylesheet" href="royalwin/fonts/line-icons.css" type="text/css">
</head>
<body>
    <header class="main_header_area">
        <div class="header-content py-1 bg-theme">
            <div class="container d-flex align-items-center justify-content-between">
                <div class="links">
                    <ul>
                      <!--  <li><a href="#" class="white"><i class="icon-calendar white"></i> Thursday, Mar 26, 2021</a></li>
                        <li><a href="#" class="white"><i class="icon-location-pin white"></i>  Hollywood, America</a></li>
                        <li><a href="#" class="white"><i class="icon-clock white"></i> Mon-Fri: 10 AM – 5 PM</a></li>-->
                    </ul>
                </div>
                <div class="links float-right">
                    <ul>  
                        <li><a href="https://www.facebook.com/share/1DGmgRCRmc/?mibextid=wwXIfr"class="white"><i class="fab fa-facebook" aria-hidden="true"></i></a></li>
                        <li>
                            <a href="https://www.instagram.com/steelo_srilanka?igsh=MTI5bXBhMm83aWN1dA%3D%3D&utm_source=qr" class="white">
                              <i class="fab fa-instagram" aria-hidden="true"></i>
                            </a>
                          </li>

                          <li>
                            <a href="https://www.tiktok.com/@steelo_srilanka?_t=ZP-8zzXGS225nT&_r=1" class="white">
                              <i class="fab fa-tiktok" aria-hidden="true"></i>
                            </a>
                          </li>
                         
                       
                     <!--   <li><a href="#" class="white"><i class="fab fa-linkedin " aria-hidden="true"></i></a></li>-->
                    </ul>
                </div>
            </div>
        </div>
        <!-- Navigation Bar -->
        <div class="header_menu" id="header_menu">
            <nav class="navbar navbar-default">
                <div class="container">
                    <div class="navbar-flex d-flex align-items-center justify-content-between w-100 pb-3 pt-3">
                        <!-- Brand and toggle get grouped for better mobile display -->
                        <div class="navbar-header">
                        <a class="navbar-brand" href="<?php echo e(url('/')); ?>">
                        <img style="height:100px;" src="<?php echo e(asset('royalwin/images/logo.png')); ?>" alt="image">
                        </a>

                        </div>
                        <!-- Collect the nav links, forms, and other content for toggling -->
                        <div class="navbar-collapse1 d-flex align-items-center" id="bs-example-navbar-collapse-1">
                            <ul class="nav navbar-nav" id="responsive-menu">
                                <li class="dropdown submenu active">
                                    <a href="/" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">Home </i></a>
                                </li>

                                <a href="/aboutus">About Us</a>

                                <li class="submenu dropdown">
                                    <a href="/tourpackages" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">Tour Packages </i></a> 
                                </li>
                                <li class="submenu dropdown">
                                    <a href="/contactus" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">Contact Us </a>                                  
                                </li>
                                
                               <!-- <li class="search-main"><a href="#search1" class="mt_search"><i class="fa fa-search"></i></a></li> -->
                            </ul>
                        </div><!-- /.navbar-collapse -->   
                        <div class="register-login d-flex align-items-center">
                            <a href="#" data-bs-toggle="modal" data-bs-target="#exampleModal" class="me-3">
                              <!--  <i class="icon-user"></i> Login/Register -->
                            </a>
                            <a href="/booking" class="nir-btn white">Book Now</a>
                        </div> 

                        <div id="slicknav-mobile"></div>
                    </div>
                </div><!-- /.container-fluid --> 
            </nav>
        </div>
        <!-- Navigation Bar Ends -->
    </header>
    
<section class="breadcrumb-main pb-20 pt-14" style="background-image: url('<?php echo e(asset('royalwin/images/bg/tp5.jpg')); ?>');">
    <div class="section-shape section-shape1 top-inherit bottom-0" style="background-image: url('<?php echo e(asset('royalwin/images/shape8.png')); ?>');"></div>
    <div class="breadcrumb-outer">
        <div class="container">
            <div class="breadcrumb-content text-center">
                <h1 class="mb-3">Booking</h1>
                <nav aria-label="breadcrumb" class="d-block">
                    <ul class="breadcrumb">
                        <li class="breadcrumb-item"><a href="/">Home</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Booking</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
    <div class="dot-overlay"></div>
</section>
<!-- BreadCrumb Ends --> 

<!-- top Destination starts -->
<section class="trending pt-6 pb-0 bg-lgrey">
    <div class="container">
        <div class="row">
            <div class="col-lg-8 mb-4">
                <div class="payment-book">
                    <div class="booking-box">
                        <div class="customer-information mb-4">
                            <h3 class="border-b pb-2 mb-2">Traveller Information</h3>   
                                                    
                            <form id="bookingForm" class="mb-2" action="<?php echo e(route('booking.store')); ?>" method="POST">
                                <?php echo csrf_field(); ?>
                                <h5>Book Your Package</h5>
                                <div class="row">
                                    <div class="col-md-2">
                                        <div class="form-group mb-2">
                                            <label for="title">Title</label>
                                            <div class="input-box">
                                                <select class="niceSelect" name="title" id="title" >
                                                    <option value="">Select</option>
                                                    <option value="Mr.">Mr.</option>
                                                    <option value="Mrs.">Mrs.</option>
                                                </select>
                                            </div>                            
                                        </div>
                                    </div>
                                    <div class="col-md-5">
                                        <div class="form-group mb-2">
                                            <label for="first_name">First Name</label>
                                            <input type="text" name="first_name" id="first_name" placeholder="First Name" >
                                        </div>
                                    </div>
                                    <div class="col-md-5">
                                        <div class="form-group mb-2">
                                            <label for="last_name">Last Name</label>
                                            <input type="text" name="last_name" id="last_name" placeholder="Last Name" >
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group mb-2">
                                            <label for="email">Email</label>
                                            <input type="email" name="email" id="email" placeholder="Email Address" >
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group mb-2">
                                            <label for="phone">Phone</label>
                                            <input type="text" name="phone" id="phone" placeholder="Phone No." >
                                        </div>
                                    </div>
                                    <div class="col-md-6 col-sm-6">
                                        <div class="form-group mb-2">
                                            <label for="gender">Gender</label>
                                            <div class="input-box">
                                                <select class="niceSelect" name="gender" id="gender" >
                                                    <option value="">Select Gender</option>
                                                    <option value="Male">Male</option>
                                                    <option value="Female">Female</option>
                                                </select>
                                            </div>                            
                                        </div>
                                    </div>
                                    <div class="col-md-6 col-sm-6">
                                        <div class="form-group mb-2">
                                            <label for="dob">DOB</label>
                                            <div class="input-box">
                                                <input id="dob" type="date" name="dob" >
                                            </div> 
                                        </div>
                                    </div>
                                    <div class="col-md-6 col-sm-12">
                                        <div class="form-group mb-2">
                                            <label for="destination">Destination</label>
                                            <input type="text" name="destination" id="destination" placeholder="Destination" >                           
                                        </div>
                                    </div>
                                    <div class="col-md-6 col-sm-12">
                                        <div class="form-group mb-2">
                                            <label for="phone">City</label>
                                            <input type="text" name="city" id="city" placeholder="Your City." >    
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group mb-2">
                                            <label for="address1">Address Line 1</label>
                                            <input type="text" name="address1" id="address1" placeholder="Address line 1" >
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group mb-2">
                                            <label for="address2">Address Line 2</label>
                                            <input type="text" name="address2" id="address2" placeholder="Address line 2">
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group mb-2">
                                         <label for="packages">Select a Package</label>
                                         <select class="niceSelect" name="packages" id="packages">
                                            <option value="">Select a Package</option>
                                            <?php $__currentLoopData = $packages; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $package): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                                                <option value="<?php echo e($package->title); ?>"><?php echo e($package->title); ?></option>
                                            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                                        </select>
                                        
                                        </div>
                                    </div>
                                    <div class="col-md-12">
                                        <button type="submit" class="nir-btn float-lg-end w-25">Submit</button>                             
                                    </div>
                                </div>
                            </form>

                        </div>
                        <div class="customer-information mb-4 d-flex align-items-center bg-grey rounded p-4">
                            <i class="fa fa-grin-wink rounded fs-1 bg-theme white p-3 px-4"></i>
                            <div class="customer-info ps-4">
                                <h6 class="mb-1">Terms and Conditions:</h6>
                              <a href="/terms">  <small>Terms</small> </a>
                            </div>
                        </div>
                        <div class="customer-information card-information">
                            <!--<h3 class="border-b pb-2 mb-2">How do you want to pay?</h3>-->

                            <div class="trending-topic-main">
                             
                            <!--    <ul class="nav nav-tabs nav-pills nav-fill w-50" id="postsTab1" role="tablist">
                                    <li class="nav-item me-2 ms-0" role="presentation">
                                        <button aria-controls="card" aria-selected="false" class="nav-link active" data-bs-target="#card" data-bs-toggle="tab" id="card-tab" role="tab" type="button">Credit/Debit card</button>
                                    </li>
                                    <li class="nav-item m-0" role="presentation">
                                        <button aria-controls="paypal" aria-selected="true" class="nav-link" data-bs-target="#paypal" data-bs-toggle="tab" id="paypal-tab" role="tab" type="button">Digital Payment</button>
                                    </li>
                                </ul>-->
                              
                                <div class="tab-content" id="postsTabContent1">
                                  
                                    <div aria-labelledby="card-tab" class="tab-pane fade active show" id="card" role="tabpanel">
                                   
                                    </div>

                                   
                                    <div aria-labelledby="paypal-tab" class="tab-pane fade" id="paypal" role="tabpanel">
                                        <div class="paypal-card">
                                            <h5 class="mb-2 border-b pb-2"><i class="fab fa-paypal"></i> Paypal</h5>
                                            <ul class="">
                                                <li class="d-block">To make the payment process secure and complete you will be redirected to Paypal Website.</li>
                                                <li class="d-block">
                                                    <a href="" class="theme">Checkout via Paypal <i class="fa fa-long-arrow-alt-right"></i></a>
                                                </li>
                                                <li class="d-block">The total Amount you will be charged is: <span class="fw-bold theme">$ 245.50</span></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="booking-terms border-t pt-3 mt-3">
                              <!--  <form class="d-lg-flex align-items-center">
                                    <div class="form-group mb-2 w-75">
                                        <input type="checkbox"> By continuing, you agree to the <a href="#">Terms and Conditions.</a>
                                    </div>
                                    <a href="#" class="nir-btn float-lg-end w-25">CONFIRM BOOKING</a>
                                </form>-->
                
                            </div>
                        </div> 
                    </div>
                </div>
            </div>

           <div class="col-lg-4 mb-4 ps-ld-4">
                <div class="sidebar-sticky">
                    <div class="sidebar-item bg-white rounded box-shadow overflow-hidden p-3 mb-4">
                        <h4> Booking </h4>
                        <div class="trend-full border-b pb-2 mb-2">
                            <div class="row">
                                <div class="col-lg-4 col-md-4">
                                   <div class="trend-item2 rounded">
                                    <a href="destination-single1.html" style="background-image: url('<?php echo e(asset('royalwin/images/b1.jpg')); ?>');"></a>
                                         <div class="color-overlay"></div>
                                    </div> 
                                </div>
                                <div class="col-lg-8 col-md-8 ps-0">
                                    <div class="trend-content position-relative">
                                        <h5 class="mb-1"><a href="grid-leftfilter.html">Need Help? We’ve Got You!</a></h5>
                                        <h6 class="theme mb-0"><i class="icon-location-pin"></i> Only the best destinations, already chosen.</h6>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="trend-check border-b pb-2">
                            <div class="row">
                                <div class="col-lg-6">
                                    <div class="trend-check-item bg-grey rounded p-3 mb-2">
                                        <p class="mb-0"><b>Fully secure & privacy-focused</b></p>
                                      
                                        <small>Your data is protected. We’ll never spam or share your informations</small>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="trend-check-item bg-grey rounded p-3 mb-2">
                                        <p class="mb-0"><b>Translators</b></p>
                                        <h6 class="mb-0"></h6>
                                        <small>Our team includes the best translators for seamless support</small>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>  
                   
                   
                </div>
            </div>
        </div>
    </div>
</section>
<section class="discount-action pt-0" style="background-image:url('<?php echo e(asset('royalwin/images/section-bg1.png')); ?>'); background-position:center;">
    <div class="container">
        <div class="call-banner rounded pt-10 pb-14">
            <div class="call-banner-inner w-75 mx-auto text-center px-5">
                <div class="trend-content-main">
                    <div class="trend-content mb-5 pb-2 px-5">
                        <h5 class="mb-1 theme">Love Where Your're Going</h5>
                        <h2><a href="/">Explore Your Life, <span class="theme1"> Travel Where You Want!</span></a></h2>
                        <p>With Steelo Tours & Holidays , your dream getaway is just a step away. From relaxing beaches to thrilling adventures, we’ll take you wherever your heart desires — in comfort and style.</p>
                    </div>
                    <div class="video-button text-center position-relative">
                         <div class="call-button text-center">
                        <!--    <button type="button" class="play-btn js-video-button" data-video-id="152879427" data-channel="vimeo">
                                <i class="fa fa-play bg-blue"></i>
                            </button> -->
                        </div>
                        <div class="video-figure"></div>
                    </div>
                </div>
            </div>
        </div>     
    </div>    
    <div class="white-overlay"></div>
    <div class="white-overlay"></div>
    <div class="section-shape top-inherit bottom-0" style="background-image: url('<?php echo e(asset('royalwin/images/shape6.png')); ?>');"></div>
</section>
<!-- Discount action Ends -->
<footer class="pt-20 pb-4" style="background-image: url('<?php echo e(asset('royalwin/images/background_pattern.png')); ?>');">
    <div class="section-shape top-0" style="background-image: url('<?php echo e(asset('royalwin/images/shape8.png')); ?>');"></div>
    <!-- Instagram starts -->
   
    <!-- Instagram ends -->
    <div class="footer-upper pb-4">
        <div class="container">
            <div class="row">
                <div class="col-lg-4 col-md-6 col-sm-12 mb-4 pe-4">
                    <div class="footer-about">
                        <img style="height:100px" src="royalwin/images/logo.png" alt="">
                        <p class="mt-3 mb-3 white">
                            Explore the world with Steelo Tours & Holidays — personalized, affordable holidays in Sri Lanka and beyond. Your dream journey awaits!
                        </p>
                        <ul>
                            
                            <li class="white"><strong>Location :</strong> A/B-1/47, Ranpokunagama , Nittambuwa, Sri Lanka</li>
                            <li class="white"><strong>Email :</strong> Info@steelosrilanka.com</li>
                            <li class="white"><strong>Website :</strong> https://steelosrilanka.com</li>
                            <li class="white"><strong>Contact No :</strong>
                                +94 77 773 3113 ,<br> +94 77 463 3113</li>
                        </ul>
                    </div>
                </div>
                <div class="col-lg-2 col-md-6 col-sm-12 mb-4">
                    <div class="footer-links">
                        <h3 class="white">Quick link</h3>
                        <ul>
                            <li><a href="/aboutus">About Us</a></li>
                           <!-- <li><a href="about-us.html">Delivery Information</a></li>-->
                            <li><a href="/terms">Privacy Policy</a></li>
                            <li><a href="/terms">Terms &amp; Conditions</a></li>
                            <li><a href="/contactus">Customer Service</a></li>
                            <li><a href="/terms">Return Policy</a></li>
                        </ul>
                    </div>
                </div>
                <div class="col-lg-2 col-md-6 col-sm-12 mb-4">
                    <div class="footer-links">
                        <h3 class="white">Categories</h3>
                        <ul>
                          <li><a href="/tourpackages">Travel</a></li>
                          <li><a href="/tourpackages">Destinations</a></li>
                          <li><a href="/aboutus">Business</a></li>
                        </ul>
                    </div>
                </div>
               <div class="col-lg-4 col-md-6 col-sm-12 mb-4">
                    <div class="footer-links">
                        <h3 class="white">Start your journey today</h3>
                        <div class="newsletter-form ">
                            <p class="mb-3">Discover our most-loved destinations and must-do tours, handpicked by our travel experts for your next unforgettable journey.</p>
                        </div> 
                    </div>  
                </div>
            </div>
        </div>
    </div>

    <div class="footer-payment">
        <div class="container">
            <div class="row footer-pay align-items-center justify-content-between text-lg-start text-center">
                <div class="col-lg-8 footer-payment-nav mb-4">
                    <ul class="">
                        <li class="me-2">We Support:</li>
                        <li class="me-2"><i class="fab fa-cc-mastercard fs-4"></i></li>
                        <li class="me-2"><i class="fab fa-cc-paypal fs-4"></i></li>
                        <li class="me-2"><i class="fab fa-cc-stripe fs-4"></i></li>
                        <li class="me-2"><i class="fab fa-cc-visa fs-4"></i></li>
                        <li class="me-2"><i class="fab fa-cc-discover fs-4"></i></li>
                    </ul>
                </div>
                <div class="col-lg-4 footer-payment-nav mb-4">
                    <ul class="d-flex align-items-center">
                    
                    </ul>
                </div>
            </div>    
        </div>
    </div>

    <div class="footer-copyright">
        <div class="container">
            <div class="copyright-inner rounded p-3 d-md-flex align-items-center justify-content-between">
                <div class="copyright-text">
                    <a href="https://stepheninnovations.com/ "><span style="color: white; ">2025 Copyright © Steelo Tours & Holidays All Rights Reserved | Powered By STEPHEN</span> <span style="color: red; ">INNOVATIONS</span> <span style="color: white; "> (PVT) LTD</span>
                </div>
                <div class="social-links">
                    <ul>  
                        <li><a href="https://www.facebook.com/share/1DGmgRCRmc/?mibextid=wwXIfr"><i class="fab fa-facebook" aria-hidden="true"></i></a></li>
 
                         <li><a href="https://www.instagram.com/steelo_srilanka?igsh=MTI5bXBhMm83aWN1dA%3D%3D&utm_source=qr"><i class="fab fa-instagram" aria-hidden="true"></i></a></li> 
                        
                         <li>
                             <a href="https://www.tiktok.com/@steelo_srilanka?_t=ZP-8zzXGS225nT&_r=1">
                               <i class="fab fa-tiktok" aria-hidden="true"></i>
                             </a>
                           </li>
                     </ul>
                </div>
            </div>    
        </div>
    </div>
    <div id="particles-js"></div>
</footer>
<!-- partner starts -->

<script src="royalwin/js/jquery-3.5.1.min.js"></script>
<script src="royalwin/js/bootstrap.min.js"></script>
<script src="royalwin/js/particles.js"></script>
<script src="royalwin/js/particlerun.js"></script>
<script src="royalwin/js/plugin.js"></script>
<!--<script src="royalwin/js/main.js"></script>-->
<script src="royalwin/js/custom-swiper.js"></script>
<script src="royalwin/js/custom-nav.js"></script>
</body>
</html>




<?php /**PATH C:\Users\stefa\Desktop\steloo\eliora_tours\resources\views/royalwingsviews/book.blade.php ENDPATH**/ ?>