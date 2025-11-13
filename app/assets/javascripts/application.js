// This is a manifest file that'll be compiled into application.js, which will include all the files
// listed below.
//
// Any JavaScript/Coffee file within this directory, lib/assets/javascripts, vendor/assets/javascripts,
// or any plugin's vendor/assets/javascripts directory can be referenced here using a relative path.
//
// It's not advisable to add code directly here, but if you do, it'll appear at the bottom of the
// compiled file. JavaScript code in this file should be added after the last require_* statement.
//
// Read Sprockets README (https://github.com/rails/sprockets#sprockets-directives) for details
// about supported directives.
//
//= require jquery
//= require jquery_ujs
//= require turbolinks
//= require_tree .

$(document).on("click",".confirm_subscription",function(){
  $(".loader").show();
	var plan        =   $("#subscription_plan").val();
  var cardname    =   $("#subscription_cardhname").val();
  var ccnumber    =   $("#subscription_ccnumber").val();
  var cvc         =   $("#subscription_cccvc").val();
  var month       =   $("#month").val();
  var year        =   $("#year").val();
  var billing     =   $("#autocomplete").val();
  var city        =   $("#locality").val();
  var postal_code =   $("#postal_code").val();

  $.ajax({
    type: "post",
    url: "/subscriptions",
    data: { subscription: { plan_id: plan, cardholdername: cardname, cardnumber: ccnumber, cvv: cvc, month: month, year: year, billingaddress: billing, billercity: city, billerzipcode: postal_code } },
    success: function(){
      $('#subscription_ccnumber').val("");
      $(".loader").hide();
      $('#subscription_cccvc').val("");
      $(".confirm_subscription").hide();
      $(".next_subscription").show();
    	}
  });
});