
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="zxx">
<?php $__env->startSection('title', $title); ?>
<?php $__env->startSection('content'); ?>
<body>
   
<!-- banner starts -->
<section class="breadcrumb-main pb-20 pt-14" style="background-image: url('<?php echo e(asset('royalwin/images/bg/aerial-drone-view-kandy-lake-city-famous-country-landmark-sri-lanka.jpg')); ?>');">
    <div class="section-shape section-shape1 top-inherit bottom-0" style="background-image: url('<?php echo e(asset('royalwin/images/shape8.png')); ?>');"></div>
    <div class="breadcrumb-outer">
        <div class="container">
            <div class="breadcrumb-content text-center">
                <h1 class="mb-3">Package Details</h1>
                <nav aria-label="breadcrumb" class="d-block">
                    <ul class="breadcrumb">
                        <li class="breadcrumb-item"><a href="/" style="color: #00cdfe;">Home</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Package Details</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
    <div class="dot-overlay"></div>
</section>
<!-- banner ends -->

<!-- top Destination starts -->
<section class="trending pt-6 pb-0 bg-lgrey">
    <div class="container">
        <div class="row">
            <div class="col-lg-8">
                <div class="single-content">
                    <div id="highlight">
                        <div class="single-full-title border-b mb-2 pb-2">
                            <div class="single-title">
                                <h2 class="mb-1"><?php echo e($selectedTour['title']); ?></h2>
                            </div>
                        </div>
                        <div class="description-images mb-4" style="width: 100%; height: 500px; overflow: hidden; border-radius: 10px;">
                            <img src="<?php echo e(asset($selectedTour['image'])); ?>" alt=""
                                 style="width: 100%; height: 100%; object-fit: cover; border-radius: 10px;">
                        </div>
                        
            
                        <div class="description mb-2" id="description">  
                            <h4>Description and Tour Highlights </h4>
                        
                            <?php
                                $longDescriptions = json_decode($selectedTour['longdescription'], true);
                            ?>
                        
                            <?php if($longDescriptions && is_array($longDescriptions)): ?>
                                <?php $__currentLoopData = $longDescriptions; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $section): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                                    <p><strong><?php echo e($section['topic']); ?></strong></p>
                                    <?php if(isset($section['points']) && is_array($section['points'])): ?>
                                        <ul>
                                            <?php $__currentLoopData = $section['points']; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $point): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                                                <li><?php echo e($point); ?></li>
                                            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                                        </ul>
                                    <?php endif; ?>
                                <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                            <?php else: ?>
                                <p><?php echo e($selectedTour['longdescription']); ?></p> 
                            <?php endif; ?>
                        </div>
                        
            
                        <div class="tour-includes mb-4">
                            <table>
                                <tbody>
                                    <tr>
                                        <td><i class="fa fa-clock-o pink mr-1" aria-hidden="true"></i> <?php echo e($selectedTour['duration']); ?></td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
            
                        <div class="description mb-2" id="include">
                            <div class="row">                              
                                <div class="col-lg-6 col-md-6 mb-2">
                                    <div class="desc-box bg-grey p-4 rounded">
                                        <h5 class="mb-2">What’s Included</h5>
                                        <ul>
                                            <?php $__currentLoopData = $selectedTour['included']; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $included): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                                                <li class="d-block pb-1"><i class="fa fa-check pink mr-1"></i> <?php echo e($included); ?></li>
                                            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                                        </ul>
                                    </div>
                                </div>
                                <div class="col-lg-6 col-md-6 mb-2">
                                    <div class="desc-box bg-grey p-4 rounded">
                                        <h5 class="mb-2">Non Included</h5>
                                        <ul>
                                            <?php $__currentLoopData = $selectedTour['nonincluded']; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $nonincluded): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                                                <li class="d-block pb-1"><i class="fa fa-close pink mr-1"></i> <?php echo e($nonincluded); ?></li>
                                            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                                        </ul>
                                    </div>
                                </div>
                                <div class="col-lg-6 col-md-6 mb-2">
                                    <div class="desc-box bg-grey p-4 rounded">
                                        <h5 class="mb-2">Destinations and Schedule </h5>
                                        <?php $__currentLoopData = $selectedTour['location']; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $location): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                                            <div class="destination-item mb-2">
                                                <i class="fa fa-map-marker-alt"></i> <?php echo e($location); ?>

                                            </div>
                                        <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                                    </div>
                                </div>
                            </div>
                        </div>                     
                    </div>
            
                    <div id="single-map" class="single-map mb-4">
                        <h4>Map</h4>
                        <div class="map rounded overflow-hidden">
                            <div style="width: 100%">
                                <iframe class="rounded overflow-hidden" height="400" src="<?php echo $selectedTour['mapsrc']; ?>"></iframe>
                            </div>
                        </div>
                    </div>          
                </div>
            </div>
            
            

            <div class="col-lg-4 ps-lg-4">
                <div class="sidebar-sticky sticky1">
                    <div class="tabs-navbar bg-lgrey mb-4 bordernone rounded overflow-hidden">
                        <div class="row">
                            <div class="col-md-12">
                                <ul id="tabs" class="nav nav-tabs bordernone mb-0">
                                    <li class="active">
                                        <a data-toggle="tab" href="#highlight" class="rounded box-shadow mb-2 border-all">Package Topic</a>
                                    </li>
                                    <li>
                                        <a data-toggle="tab" href="#description" class="rounded box-shadow mb-2 border-all">Description</a>
                                    </li>
                                    <li>
                                        <a data-toggle="tab" href="#include" class="rounded box-shadow mb-2 border-all">Whats Include</a>
                                    </li>

                                    <li>
                                        <a data-toggle="tab" href="#single-map" class="rounded box-shadow mb-2 border-all">Map</a>
                                    </li>
                                  
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- top Destination ends -->

<!-- Discount action starts -->
<section class="discount-action pt-0" style="background-image:url('<?php echo e(asset('royalwin/images/section-bg1.png')); ?>'); background-position:center;">
    <div class="container">
        <div class="call-banner rounded pt-10 pb-14">
            <div class="call-banner-inner w-75 mx-auto text-center px-5">
                <div class="trend-content-main">
                    <div class="trend-content mb-5 pb-2 px-5">
                        <h5 class="mb-1 theme">Love Where Your're Going</h5>
                        <h2><a href="/tourpackage">Explore Your Life, <span class="theme1"> Travel Where You Want!</span></a></h2>
                        <p>With STEELO Sri Lanka, your dream getaway is just a step away. From relaxing beaches to thrilling adventures, we’ll take you wherever your heart desires — in comfort and style.</p>
                    </div>
                    <div class="video-button text-center position-relative">
                         <div class="call-button text-center">
                           <!-- <button type="button" class="play-btn js-video-button" data-video-id="152879427" data-channel="vimeo">
                                <i class="fa fa-play bg-blue"></i>
                            </button>-->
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


<?php $__env->stopSection(); ?>
<style>
    .description ul {
      list-style-type: disc !important;
      margin-left: 20px !important;
      padding-left: 20px !important;
    }
    
    .description ul li {
      display: list-item !important;
      margin-bottom: 4px;
    }
    </style>
    
</body>
<?php echo $__env->make('royalwingsviews.layouts.app', \Illuminate\Support\Arr::except(get_defined_vars(), ['__data', '__path']))->render(); ?><?php /**PATH C:\Users\stefa\Desktop\steloo\eliora_tours\resources\views/royalwingsviews/tourpackagedetails.blade.php ENDPATH**/ ?>