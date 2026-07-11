/*
==================================================
 BC-AFK
 NUI JavaScript Controller
==================================================
*/


let container = document.getElementById("container");

let timerText = document.getElementById("time");

let messageText = document.getElementById("message");

let titleText = document.getElementById("title");

let notifyBox = document.getElementById("notify");

let notifyText = document.getElementById("notifyText");

let progressCircle = document.querySelector(".progress");



const circleLength = 440;

let maxTime = 0;



/*
==================================================
 NUI Messages
==================================================
*/


window.addEventListener(
    "message",
    function(event) {


        let data = event.data;



        if(data.action === "warning") {


            showWarning(data);


        }



        if(data.action === "update") {


            updateTimer(data.timer);


        }



        if(data.action === "hide") {


            hideWarning();


        }



        if(data.action === "notify") {


            notify(data.message);


        }



    }
);



/*
==================================================
 Show Warning
==================================================
*/


function showWarning(data) {


    container.classList.remove(
        "hidden"
    );


    titleText.innerText =
        data.title || "BC-AFK";


    messageText.innerText =
        data.message ||
        "You are inactive.";



    maxTime =
        data.timer || 60;



    updateTimer(maxTime);



    playSound(
        "warning"
    );

}



/*
==================================================
 Countdown Update
==================================================
*/


function updateTimer(seconds) {


    timerText.innerText =
        seconds;



    let percent =
        seconds / maxTime;



    let offset =
        circleLength -
        (circleLength * percent);



    progressCircle.style.strokeDashoffset =
        offset;



    if(seconds <= 10) {


        progressCircle.style.stroke =
            "#ff0000";


    }



}



/*
==================================================
 Hide Warning
==================================================
*/


function hideWarning() {


    container.classList.add(
        "hidden"
    );


    progressCircle.style.strokeDashoffset =
        0;


}



/*
==================================================
 Notifications
==================================================
*/


function notify(text) {


    notifyText.innerText =
        text;



    notifyBox.classList.remove(
        "hidden"
    );



    setTimeout(
        function(){

            notifyBox.classList.add(
                "hidden"
            );

        },

        5000

    );

}



/*
==================================================
 Sounds
==================================================
*/


function playSound(type) {


    let sound;



    if(type === "warning") {


        sound =
        new Audio(
            "sounds/warning.ogg"
        );


    }


    if(type === "kick") {


        sound =
        new Audio(
            "sounds/kick.ogg"
        );


    }



    if(sound) {


        sound.volume = 0.5;

        sound.play();


    }

}