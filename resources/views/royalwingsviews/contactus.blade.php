@extends('royalwingsviews.layouts.app')
@section('title', $title)
@section('content')
<body>

<!-- BreadCrumb Starts -->  
<section class="breadcrumb-main pb-20 pt-14" style="background-image: url('{{ asset('royalwin/images/bg/p19.jpg') }}');">
    <div class="section-shape section-shape1 top-inherit bottom-0" style="background-image: url('{{ asset('royalwin/images/shape8.png') }}');"></div>
    <div class="breadcrumb-outer">
        <div class="container">
            <div class="breadcrumb-content text-center">
                <h1 class="mb-3">Contact Us</h1>
                <nav aria-label="breadcrumb" class="d-block">
                    <ul class="breadcrumb">
                        <li class="breadcrumb-item"><a href="/" style="color: #00cdfe;">Home</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Contact Us</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
    <div class="dot-overlay"></div>
</section>
<!-- BreadCrumb Ends --> 

<!-- contact starts -->
<section class="contact-main pt-6 pb-60">
    <div class="container">
        <div class="contact-info-main mt-0">
            <div class="row">
                <div class="col-lg-10 col-offset-lg-1 mx-auto">
                    <div class="contact-info bg-white">
                        <div class="contact-info-title text-center mb-4 px-5">
                            <h3 class="mb-1">INFORMATIONS ABOUT US</h3>
                            <p class="mb-0">"Get to know who we are, what we do, and how we make your journeys memorable."</p>
                        </div>

                        <div class="contact-info-content row mb-1">
                            <div class="col-lg-6 col-md-8 mx-auto mb-4">
                                <div class="info-item bg-lgrey px-4 py-5 border-all text-center rounded shadow-sm">
                                    <div class="info-icon mb-3">
                                        <i class="fa fa-building theme fa-2x"></i>
                                    </div>
                                    <div class="info-content">
                                        <h3 class="mb-2">Steelo Tours & Holidays</h3>
                                        
                                        <p class="mb-1">
                                            <i class="fa fa-map-marker-alt theme me-2"></i>
                                            A/B-1/47, Ranpokunagama, Nittambuwa, Sri Lanka
                                        </p>
                        
                                        <p class="mb-1">
                                            <i class="fa fa-phone theme me-2"></i>
                                            Phone: <a href="tel:+94777733113" style="color: inherit;">+94 77 773 3113</a><br>
                                            <i class="fa fa-phone theme me-2"></i>  Phone: <a href="tel:+94774633113" style="color: inherit;">+94 77 463 3113</a>
                                        </p>
{{--                         
                                        <p class="mb-1">
                                            <i class="fab fa-whatsapp theme me-2"></i>
                                            WhatsApp: 
                                            <a href="https://wa.me/94777733113" target="_blank" style="color: inherit;">+94 77 773 3113</a> / 
                                            <a href="https://wa.me/94774633113" target="_blank" style="color: inherit;">+94 77 463 3113</a>
                                        </p> --}}
                        
                                        <p class="mb-1">
                                            <i class="fa fa-envelope theme me-2"></i>
                                            Email: 
                                            {{-- <a href="mailto:info@steelosrilanka.com" style="color: inherit;">info@steelosrilanka.com</a> / --}}
                                            <a href="mailto:Info@steelosrilanka.com" style="color: inherit;">Info@steelosrilanka.com</a>
                                        </p>
                        
                                        <p class="mb-0">
                                            <i class="fa fa-globe theme me-2"></i>
                                            Website: <a href="https://www.steelosrilanka.com" target="_blank" style="color: inherit;">www.steelosrilanka.com</a>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                        

                        
                        <div class="col-12">
                            <div class="map rounded overflow-hidden mb-md-4">
                                <iframe
                                    src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3958.907094950801!2d80.1062271793457!3d7.136741600000016!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3ae303594559bc7d%3A0x7a317f138215c818!2sSteelo%20Tours%20%26%20Holidays!5e0!3m2!1sen!2slk!4v1759121496379!5m2!1sen!2slk"
                                    width="100%"
                                    height="500"
                                    style="border:0;"
                                    allowfullscreen=""
                                    loading="lazy"
                                    referrerpolicy="no-referrer-when-downgrade">
                                </iframe>
                            </div>
                        </div>
                        
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>


@endsection
</body>