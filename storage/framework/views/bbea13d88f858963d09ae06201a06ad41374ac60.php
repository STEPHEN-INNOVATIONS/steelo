<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
<!-- Favicon -->
<link rel="shortcut icon" type="image/x-icon" href="<?php echo e(asset('royalwin/images/favicon.png')); ?>">

<!-- Bootstrap core CSS -->
<link href="<?php echo e(asset('royalwin/css/bootstrap.min.css')); ?>" rel="stylesheet" type="text/css">

<!-- Custom CSS -->
<link href="<?php echo e(asset('royalwin/css/style.css')); ?>" rel="stylesheet" type="text/css">

<!-- Plugin CSS -->
<link href="<?php echo e(asset('royalwin/css/plugin.css')); ?>" rel="stylesheet" type="text/css">

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.11.2/css/all.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">


<!-- Line Icons -->
<link rel="stylesheet" href="<?php echo e(asset('royalwin/fonts/line-icons.css')); ?>" type="text/css">

<title><?php echo $__env->yieldContent('title'); ?></title>
</head>

<body>
<?php echo $__env->make('royalwingsviews.layouts.header', \Illuminate\Support\Arr::except(get_defined_vars(), ['__data', '__path']))->render(); ?>
<?php echo $__env->yieldContent('content'); ?>
<?php echo $__env->make('royalwingsviews.layouts.footer', \Illuminate\Support\Arr::except(get_defined_vars(), ['__data', '__path']))->render(); ?>
</body>


<script src="<?php echo e(asset('royalwin/js/jquery-3.5.1.min.js')); ?>"></script>
<script src="<?php echo e(asset('royalwin/js/bootstrap.min.js')); ?>"></script>
<script src="<?php echo e(asset('royalwin/js/particles.js')); ?>"></script>
<script src="<?php echo e(asset('royalwin/js/particlerun.js')); ?>"></script>
<script src="<?php echo e(asset('royalwin/js/plugin.js')); ?>"></script>
<script src="<?php echo e(asset('royalwin/js/main.js')); ?>"></script>
<script src="<?php echo e(asset('royalwin/js/custom-swiper.js')); ?>"></script>
<script src="<?php echo e(asset('royalwin/js/custom-nav.js')); ?>"></script>

</html>
<?php /**PATH C:\Users\stefa\Desktop\steloo\eliora_tours\resources\views/royalwingsviews/layouts/app.blade.php ENDPATH**/ ?>