<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, shrink-to-fit=no">
    <meta name="csrf-token" content="<?php echo e(csrf_token()); ?>">
    <?php if(Auth::check()): ?> 
         <meta name="user_id" content="<?php echo e(Auth::user()->id); ?>" />
    <?php endif; ?>

    <title>Cork - Vuejs, HTML & Laravel Admin Dashboard Template</title>

    <link rel="stylesheet" href="<?php echo e(asset(mix('css/app.css'))); ?>">

    <link rel="shortcut icon" href="<?php echo e(asset('favicon.png')); ?>">

    <link href="https://fonts.googleapis.com/css?family=Nunito:400,600,700" rel="stylesheet">
</head>


<body>
    <noscript>
        <strong>We're sorry but Cork doesn't work properly without JavaScript enabled. Please enable it to continue.</strong>
    </noscript>

    <div id="app"></div>

    <script src="<?php echo e(asset(mix('js/main.js'))); ?>"></script>
    <script src="https://rawgit.com/cozmo/jsQR/master/dist/jsQR.js"></script>
</body>
</html>
<?php /**PATH C:\Users\stefa\Desktop\steloo\eliora_tours\resources\views/app.blade.php ENDPATH**/ ?>