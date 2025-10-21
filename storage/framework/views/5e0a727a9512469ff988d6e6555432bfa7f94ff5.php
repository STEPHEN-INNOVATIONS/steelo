
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="zxx">
<?php $__env->startSection('title', $title); ?>
<body>
<?php $__env->startSection('content'); ?>
<section class="breadcrumb-main pb-20 pt-14" style="background-image: url('<?php echo e(asset('royalwin/images/bg/train-railroad-track-against-sky.jpg')); ?>');">
    <div class="section-shape section-shape1 top-inherit bottom-0" style="background-image: url('<?php echo e(asset('royalwin/images/shape8.png')); ?>');"></div>
    <div class="breadcrumb-outer">
        <div class="container">
            <div class="breadcrumb-content text-center">
                <h1 class="mb-3">Tour List</h1>
                <nav aria-label="breadcrumb" class="d-block">
                    <ul class="breadcrumb">
                        <li class="breadcrumb-item"><a href="/" style="color: #00cdfe;">Home</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Tour Lists</li>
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
        <div class="list-results d-flex align-items-center justify-content-between">
            <div class="list-results-sort">
                
            </div>
           
        </div>

        <div class="destination-list">
            <?php $__currentLoopData = $tours; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $item): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>     
            <div class="trend-full bg-white rounded box-shadow overflow-hidden p-4 mb-4">
                <div class="row">
                    <div class="col-lg-4 col-md-3">
                       <div class="trend-item2 rounded">
                            <a href="/" style="background-image: url('<?php echo e(asset($item['image'])); ?>');"></a>
                             <div class="color-overlay"></div>
                        </div> 
                    </div>
                    <div class="col-lg-5 col-md-6">
                        <div class="trend-content position-relative text-md-start text-center">
                            <small><?php echo e($item['duration']); ?> Tours</small>
                            <h3 class="mb-1"><a href="<?php echo e(url('/tourpackage/' . $item['id'])); ?>"><?php echo e($item['title']); ?></a></h3>
                            <?php $__currentLoopData = $item ['location']; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $singlelocation): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?> 
                            <h6 class="theme mb-0"><i class="icon-location-pin"></i> <?php echo e($singlelocation); ?>   <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></h6>
                            <p class="mt-4 mb-0"><?php echo e($item['description']); ?> <br></p>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-3">
                        <div class="trend-content text-md-end text-center">                                        
                           <!-- <div class="trend-price my-2">
                                <h3 class="mb-0">$<?php echo e($item['price']); ?></h3>
                                <small><?php echo e($item['paymenttype']); ?></small>
                            </div>-->
                            <a href="<?php echo e(url('/tourpackage/' . $item['id'])); ?>" class="nir-btn">View Detail</a>
                        </div>
                    </div>
                </div>
            </div>
            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
            
            <?php $__currentLoopData = $packages; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $item): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
            <div class="trend-full bg-white rounded box-shadow overflow-hidden p-4 mb-4">
                <div class="row">
                    <div class="col-lg-4 col-md-3">
                        <div class="trend-item2 rounded">
                            <a href="<?php echo e(url('/tourpackage/' . $item->id)); ?>"
                                style="background-image: url('<?php echo e(asset('/storage/' . $item->image)); ?>');"
                                >
                            </a>
                            <div class="color-overlay"></div>
                        </div> 
                    </div>
                    <div class="col-lg-5 col-md-6">
                        <div class="trend-content position-relative text-md-start text-center">
                            <small><?php echo e($item->duration); ?> Tours</small>
                            <h3 class="mb-1">
                                <a href="<?php echo e(url('/tourpackage/' . $item->id)); ?>"><?php echo e($item->title); ?></a>
                            </h3>
                            <h6 class="theme mb-0">                            
                            <?php $__currentLoopData = $item->locations; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $location): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                              <div>
                                <i class="icon-location-pin"></i> <?php echo e($location); ?>

                              </div>
                            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>

                            </h6>
                            <p class="mt-4 mb-0"><?php echo e($item->description); ?><br></p>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-3">
                        <div class="trend-content text-md-end text-center">                                        
                           <!-- <div class="trend-price my-2">
                                <h3 class="mb-0">$<?php echo e($item->price); ?></h3>
                                <small>On Request</small>
                            </div>-->
                            <a href="<?php echo e(url('/tourpackage/' . $item->id)); ?>" class="nir-btn">View Detail</a>
                        </div>
                    </div>
                </div>
            </div>
        <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
        </div>
    </div>
</section>

<!-- top Destination ends -->

<!-- Discount action starts -->
<section class="discount-action pt-0" style="background-image: url('<?php echo e(asset('royalwin/images/section-bg1.png')); ?>'); background-position: center;">
    <div class="container">
        <div class="call-banner rounded pt-10 pb-14">
            <div class="call-banner-inner w-75 mx-auto text-center px-5">
                <div class="trend-content-main">
                    <div class="trend-content mb-5 pb-2 px-5">
                        <h5 class="mb-1 theme">Love Where Your're Going</h5>
                        <h2><a href="/">Explore Your Life, <span class="theme1"> Travel Where You Want!</span></a></h2>
                        <p>With Steelo Tours & Holidays, your dream getaway is just a step away. From relaxing beaches to thrilling adventures, we’ll take you wherever your heart desires — in comfort and style.</p>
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
    <div class="section-shape  top-inherit bottom-0" style="background-image: url(images/shape6.png);"></div>
</section>
<!-- Discount action Ends -->

<!-- partner starts -->

<!-- partner ends -->

<!-- Back to top start -->
<div id="back-to-top">
    <a href="#"></a>
</div>
<!-- Back to top ends -->

<!-- search popup -->




</body>


<?php $__env->stopSection(); ?>
</body>

<?php echo $__env->make('royalwingsviews.layouts.app', \Illuminate\Support\Arr::except(get_defined_vars(), ['__data', '__path']))->render(); ?><?php /**PATH C:\Users\stefa\Desktop\steloo\eliora_tours\resources\views/royalwingsviews/packages.blade.php ENDPATH**/ ?>