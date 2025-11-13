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
});