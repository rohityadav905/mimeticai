$(document).ready(function(){
	$('[data-toggle="tooltip"]').tooltip();
	
	$("button.navbar-toggle").click(function(){
		$("button.navbar-toggle").addClass("nav-open");
	});

	$.fn.extend({
    disable: function(state) {
        return this.each(function() {
            this.disabled = state;
        });
    },
    slideRightShow: function() {
    	return this.each(function() {
    		$(this).show('slide', {direction: 'right'}, 1000);
    	});
    },
    slideLeftHide: function() {
    	return this.each(function() {
    		$(this).hide('slide', {direction: 'left'}, 1000);
    	});
    },
    slideRightHide: function() {
    	return this.each(function() {
    		$(this).hide('slide', {direction: 'right'}, 1000);
    	});
    },
    slideLeftShow: function() {
    	return this.each(function() {
    		$(this).show('slide', {direction: 'left'}, 1000);
    	});
    }
  });

	var validateWithRegularExpression = function(element, regularExpression, validationMessageKey) {
		if(!regularExpression.test($.trim(element.value))) {
			$(element).parents("#sign_up").find('button').addClass('disable').disable(true);
			return false;
		}
		return true;
	}
	
	$("#sign_up input[type=email]").on('keyup blur change', function () {
		if($(this).val().trim()!="" && validateWithRegularExpression(this, regularExpressionMap['EMAIL'], 'EMAIL')) {
			$('#sign_up .submit_btn').removeClass('disable').disable(false);
		}
	});
	
	$("#sign_up button").click(function(){
		if(!$(this).hasClass("disable")) {
			$(".backend_waitlist").show();
		}
	});
	
	$(".backend_waitlist button").click(function(){
		if(!$(this).hasClass("disable")) {
			$(".backend_sign_in").show();
		}
	});
	
	$(".backend_sign_in button").click(function(){
		if(!$(this).hasClass("disable")) {
			$(".backend_sign_in").hide();
			$(".backend_content_wrapper").hide();
			$("#dashboard_container").show();
		}
	});
	
	$(".backend_sign_in .sync div input").click(function(){
		if($(this).prop("checked")) {
			$(".backend_sign_in .sync div span").removeClass("selected");
			$(this).siblings().addClass("selected");
			if($("#terms_and_conditions").prop("checked")) {
				$('.submit_btn').removeClass('disable').disable(false);
			}
		}
	});
	
	$("#terms_and_conditions").click(function(){
		if($(this).prop("checked") && $(".backend_sign_in .sync div input").siblings().hasClass("selected")) {
			$('.submit_btn').removeClass('disable').disable(false);
		} else {
			$('.submit_btn').addClass('disable').disable(true);
		}
	});
	
	$(".dashboard_menu li").click(function() {
		$('.dashboard_menu li').removeClass('active');
		$(this).addClass('active');
	});
	
	$("#dashboard").click(function() {
		$("#dashboard_details").slideDown();
	});
	
	$("#personal").click(function() {
		$("#personal_details").slideDown();
	});
	
	$("#preferences").click(function() {
		$("#preferences_details").slideDown();
	});
	
	$("#team").click(function() {
		$("#team_details").slideDown();
	});
	
	$("#billing").click(function() {
		$("#billing_details").slideDown();
	});

});


var validationMessageMap = {
	'EMAIL' : 'Please enter valid Email id',
	'PHONE_CODE' : 'Please enter valid Code value',
	'PHONE' : 'Please enter valid Phone Number'
}

var regularExpressionMap = {
	'EMAIL' : /^[-a-z0-9~!$%^&*_=+}{\'?]+(\.[-a-z0-9~!$%^&*_=+}{\'?]+)*@([a-z0-9_][-a-z0-9_]*(\.[-a-z0-9_]+)*\.(aero|arpa|biz|com|coop|edu|gov|info|int|mil|museum|name|net|org|pro|travel|mobi|[a-z][a-z])|([0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}))(:[0-9]{1,5})?$/i,
	'PHONE_CODE' : /^\+(?:[1-9] ?){1,6}/,
	'PHONE_NUMBER' : /^([0-9]{8,10})$/,
	'YEAR' : /^\d{4}$/
}



