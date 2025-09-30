<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
<!-- Favicon -->
<link rel="shortcut icon" type="image/x-icon" href="{{ asset('royalwin/images/favicon.png') }}">

<!-- Bootstrap core CSS -->
<link href="{{ asset('royalwin/css/bootstrap.min.css') }}" rel="stylesheet" type="text/css">

<!-- Custom CSS -->
<link href="{{ asset('royalwin/css/style.css') }}" rel="stylesheet" type="text/css">

<!-- Plugin CSS -->
<link href="{{ asset('royalwin/css/plugin.css') }}" rel="stylesheet" type="text/css">

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.11.2/css/all.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">


<!-- Line Icons -->
<link rel="stylesheet" href="{{ asset('royalwin/fonts/line-icons.css') }}" type="text/css">

<title>@yield('title')</title>
</head>

<body>
@include('royalwingsviews.layouts.header')
@yield('content')
@include('royalwingsviews.layouts.footer')
</body>


<script src="{{ asset('royalwin/js/jquery-3.5.1.min.js') }}"></script>
<script src="{{ asset('royalwin/js/bootstrap.min.js') }}"></script>
<script src="{{ asset('royalwin/js/particles.js') }}"></script>
<script src="{{ asset('royalwin/js/particlerun.js') }}"></script>
<script src="{{ asset('royalwin/js/plugin.js') }}"></script>
<script src="{{ asset('royalwin/js/main.js') }}"></script>
<script src="{{ asset('royalwin/js/custom-swiper.js') }}"></script>
<script src="{{ asset('royalwin/js/custom-nav.js') }}"></script>

</html>
