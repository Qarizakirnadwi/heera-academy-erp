window.onscroll = function() {

let nav = document.querySelector("nav");

if(window.scrollY > 50){

nav.style.position = "fixed";
nav.style.top = "0";
nav.style.width = "100%";

}
else{

nav.style.position = "relative";

}

};

let btn = document.querySelector("button");

btn.addEventListener("mouseover", function(){

btn.style.transform = "scale(1.1)";

});

btn.addEventListener("mouseout", function(){

btn.style.transform = "scale(1)";

});


function showMessage(){

alert("Thank you! Your admission form has been submitted.");

}