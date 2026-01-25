
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Tomcat Deployment</title>

<style>
body { margin:0; overflow:hidden; font-family:Arial; }

/* Scene */
.scene {
  width:100%;
  height:100vh;
  background:linear-gradient(#87ceeb 60%, #f4c27a 60%);
  position:relative;
  overflow:hidden;
}

/* Text */
.text { text-align:center; padding-top:20px; z-index:10; position:relative;}
.r1{color:red;} .r2{color:orange;} .r3{color:green;} .r4{color:blue;}

/* Sun */
.sun { width:90px;height:90px;background:gold;border-radius:50%;position:absolute;top:40px;right:80px; }

/* Parallax dunes */
.dunes {
  position:absolute;
  bottom:40%;
  width:200%;
  height:200px;
  background:radial-gradient(circle at 20% 80%, #e6b96d 40%, transparent 41%),
             radial-gradient(circle at 60% 80%, #e0ae5c 40%, transparent 41%),
             radial-gradient(circle at 90% 80%, #dba854 40%, transparent 41%);
  animation: dunesMove 10s linear infinite;
  opacity:0.6;
}
@keyframes dunesMove {
  from { transform: translateX(0); }
  to   { transform: translateX(-50%); }
}

/* Road */
.road {
  position:absolute;
  bottom:0;
  width:200%;
  height:100px;
  background: repeating-linear-gradient(
    85deg,
    #444 0 40px,
    #555 40px 80px
  );
  animation: roadMove 3s linear infinite;
}
@keyframes roadMove {
  from { transform: translateX(0); }
  to   { transform: translateX(-50%); }
}

/* Palm trees layer (parallax - slow) */
.palms {
  position:absolute;
  bottom:140px;
  width:200%;
  height:200px;
  pointer-events:none;
  animation: palmsMove 50s linear infinite;
}
@keyframes palmsMove {
  from { transform: translateX(0); }
  to   { transform: translateX(-50%); }
}
.palm {
  position:absolute;
  bottom:0;
  width:8px;
  height:60px;
  background:#5b3a1e;
}
.palm::before {
  content:"";
  position:absolute;
  top:-25px;
  left:-25px;
  width:60px;
  height:40px;
  border-radius:50%;
  background:radial-gradient(circle, #2f7d32 40%, transparent 42%);
}

/* Bushes layer (fast, tied to road motion) */
.bushes {
  position:absolute;
  bottom:90px;
  width:200%;
  height:80px;
  animation: bushesMove 3s linear infinite;
}
@keyframes bushesMove {
  from { transform: translateX(0); }
  to   { transform: translateX(-50%); }
}
.bush {
  position:absolute;
  bottom:0;
  width:50px;
  height:25px;
  background:#2e6b2e;
  border-radius:50%;
}

/* Tank group movement with acceleration */
.tank-group {
  position:absolute;
  bottom:60px;
  left:-600px;
  width:500px;
  height:200px;
  animation: moveTank 18s infinite;
}
@keyframes moveTank {
  0%   { left:-600px; }
  30%  { left:15%; }     /* accelerate */
  60%  { left:55%; }     /* cruise */
  100% { left:110%; }    /* exit */
}

/* Tank body */
.tank {
  position:relative;
  width:100%;
  height:100%;
}

/* Tank shadow */
.tank-shadow {
  position:absolute;
  bottom:15px;
  left:40px;
  width:400px;
  height:25px;
  background:rgba(0,0,0,0.4);
  filter: blur(10px);
  border-radius:50%;
}

/* Tank treads */
.tread {
  width:420px;
  height:60px;
  background: linear-gradient(to bottom, #333, #222, #333);
  position: absolute;
  bottom: 0;
  left: 20px;
  border-radius: 40px;
  border: 5px solid #111;
}

.tread-pattern {
  position: absolute;
  width: 100%;
  height: 100%;
  background: repeating-linear-gradient(
    100deg,
    transparent 0 25px,
    #555 25px 30px,
    transparent 30px 55px
  );
  border-radius: 8px;
}

/* Tank hull */
.hull {
  position: absolute;
  width: 380px;
  height: 120px;
  background: linear-gradient(to right, #556B2F, #6B8E23, #556B2F);
  bottom: 40px;
  left: 40px;
  border-radius: 70px 60px 50px 50px;
  border: 4px solid #2F4F2F;
}

/* Turret */
.turret {
  position: absolute;
  width: 180px;
  height: 80px;
  background: linear-gradient(to right, #556B2F, #6B8E23);
  border-radius: 30px 30px 50px 50px;
  bottom: 140px;
  left: 150px;
  border: 2px solid #2F4F2F;
}

/* Gun barrel */
.gun {
  position: absolute;
  width: 200px;
  height: 20px;
  background: linear-gradient(to right, #444, #222, #444);
  border-radius: 10px;
  bottom: 170px;
  left: 280px;
  border: 1px solid #111;
}

/* Gun muzzle */
.muzzle {
  position: absolute;
  width: 25px;
  height: 24px;
  background: linear-gradient(to right, #555, #333);
  border-radius: 0 50% 50% 0;
  bottom: 168px;
  left: 480px;
}

/* Tank hatch */
.hatch {
  position: absolute;
  width: 50px;
  height: 30px;
  background: #2F4F2F;
  border-radius: 10px;
  bottom: 180px;
  left: 200px;
  border: 2px solid #111;
}

/* Tank commander */
.commander {
  position: absolute;
  width: 25px;
  height: 35px;
  background: #444;
  border-radius: 5px;
  bottom: 215px;
  left: 215px;
}

.commander-head {
  position: absolute;
  width: 20px;
  height: 20px;
  background: #333;
  border-radius: 50%;
  bottom: 250px;
  left: 218px;
}

/* Tank wheels */
.wheel {
  width: 46px;
  height: 46px;
  background: #222;
  border-radius: 50%;
  position: absolute;
  bottom: 15px;
  border: 3px solid #111;
}

.wheel::after {
  content: "";
  position: absolute;
  top: 50%;
  left: 50%;
  width: 15px;
  height: 15px;
  background: #555;
  border-radius: 50%;
  transform: translate(-50%, -50%);
}

.wheel-1 { left: 60px; }
.wheel-2 { left: 120px; }
.wheel-3 { left: 180px; }
.wheel-4 { left: 240px; }
.wheel-5 { left: 300px; }
.wheel-6 { left: 360px; }

/* Exhaust */
.exhaust {
  position: absolute;
  width: 25px;
  height: 60px;
  background: linear-gradient(to top, #222, #333);
  border-radius: 15px;
  bottom: 100px;
  left: 40px;
  border: 2px solid #111;
}

/* Smoke effect */
.smoke {
  position: absolute;
  left: 32px;
  bottom: 160px;
  width: 40px;
  height: 60px;
  background: rgba(100, 100, 100, 0.3);
  border-radius: 50%;
  animation: smokePuff 2s infinite;
}

@keyframes smokePuff {
  0% { transform: translateY(0) scale(1); opacity: 0.9; }
  50% { transform: translateY(-20px) scale(1.2); opacity: 0.4; }
  100% { transform: translateY(-40px) scale(1.5); opacity: 0.7; }
}

/* Headlights */
.headlight {
  position: absolute;
  width: 20px;
  height: 20px;
  background: yellow;
  border-radius: 50%;
  bottom: 110px;
  left: 420px;
  box-shadow: 0 0 15px 5px rgba(255, 255, 200, 0.5);
}

/* Flag Pole - attached to tank */
.flag-pole {
  position: absolute;
  width: 5px;
  height: 180px;
  background: linear-gradient(to top, #333, #555, #333);
  left: 180px;
  bottom: 180px;
  border-radius: 2px;
  z-index: 12;
}

/* Flag Container - MOVED TO LEFT SIDE */
.flag-container-left {
  position: absolute;
  left: 80px;
  bottom: 300px;
  width: 100px;
  height: 60px;
  z-index: 11;
}

/* Flag on LEFT side with proper waving */
.flag-left {
  position: absolute;
  width: 100%;
  height: 100%;
  right: 0;
  top: 0;
  transform-origin: right center;
  animation: waveFlagLeft 2.5s infinite ease-in-out;
  background: linear-gradient(to bottom, 
    #FF9933 0%, 
    #FF9933 33.33%, 
    white 33.33%, 
    white 66.66%, 
    #138808 66.66%, 
    #138808 100%);
  border-radius: 4px 2px 2px 4px;
  box-shadow: -2px 0 5px rgba(0,0,0,0.2);
}

/* Different animation for left side flag */
@keyframes waveFlagLeft {
  0% { transform: skewY(0deg) scaleX(1); }
  25% { transform: skewY(-5deg) scaleX(0.95); }
  50% { transform: skewY(0deg) scaleX(0.9); }
  75% { transform: skewY(5deg) scaleX(0.95); }
  100% { transform: skewY(0deg) scaleX(1); }
}

/* Chakra - fixed and visible */
.chakra-container-left {
  position: absolute;
  top: 50%;
  left: 50%;
  width: 24px;
  height: 24px;
  transform: translate(-50%, -50%);
  z-index: 2;
}

.chakra-left {
  position: relative;
  width: 100%;
  height: 100%;
}

.chakra-circle-left {
  position: absolute;
  width: 100%;
  height: 100%;
  border: 2px solid #000080;
  border-radius: 50%;
  background: white;
}

/* Spokes - now visible with proper styling */
.spoke-left {
  position: absolute;
  width: 1.5px;
  height: 50%;
  background: #000080;
  top: 0;
  left: 50%;
  transform-origin: bottom center;
  transform: translateX(-50%) rotate(calc(var(--i) * 15deg));
}

/* Tank movement bounce */
.tank-movement {
  animation: tankBounce 1s infinite alternate ease-in-out;
}

@keyframes tankBounce {
  0% { transform: translateY(0); }
  100% { transform: translateY(5px); }
}

/* Tread movement */
.tread-move {
  animation: treadMove 0.8s linear infinite;
}

@keyframes treadMove {
  from { background-position: 0 0; }
  to { background-position: 55px 0; }
}

/* CLOUDS */
.clouds-container {
  position: absolute;
  top: 80px;
  width: 100%;
  height: 200px;
  z-index: 1;
}

.cloud {
  position: absolute;
  background: white;
  border-radius: 50%;
  filter: blur(1px);
  box-shadow: 0 0 20px rgba(255, 255, 255, 0.8);
}

.cloud-1 {
  width: 120px;
  height: 40px;
  top: 30px;
  left: 110%;
  animation: cloudMove1 35s linear infinite;
}

.cloud-2 {
  width: 150px;
  height: 50px;
  top: 80px;
  left: 120%;
  animation: cloudMove2 45s linear infinite;
  animation-delay: 5s;
}

.cloud-3 {
  width: 100px;
  height: 35px;
  top: 130px;
  left: 115%;
  animation: cloudMove3 40s linear infinite;
  animation-delay: 10s;
}

.cloud::before,
.cloud::after {
  content: '';
  position: absolute;
  background: white;
  border-radius: 50%;
}

.cloud-1::before {
  width: 50px;
  height: 50px;
  top: -20px;
  left: 20px;
}

.cloud-1::after {
  width: 60px;
  height: 60px;
  top: -25px;
  left: 60px;
}

.cloud-2::before {
  width: 70px;
  height: 70px;
  top: -30px;
  left: 30px;
}

.cloud-2::after {
  width: 50px;
  height: 50px;
  top: -20px;
  left: 90px;
}

.cloud-3::before {
  width: 40px;
  height: 40px;
  top: -15px;
  left: 25px;
}

.cloud-3::after {
  width: 45px;
  height: 45px;
  top: -20px;
  left: 60px;
}

@keyframes cloudMove1 {
  0% { transform: translateX(0); }
  100% { transform: translateX(-150vw); }
}

@keyframes cloudMove2 {
  0% { transform: translateX(0); }
  100% { transform: translateX(-180vw); }
}

@keyframes cloudMove3 {
  0% { transform: translateX(0); }
  100% { transform: translateX(-160vw); }
}

/* BIRDS */
.birds-container {
  position: absolute;
  top: 120px;
  width: 100%;
  height: 150px;
  z-index: 2;
}

.bird {
  position: absolute;
  width: 20px;
  height: 15px;
  animation: birdFly linear infinite;
}

.bird-1 {
  top: 30px;
  left: -50px;
  animation-duration: 25s;
  animation-delay: 0s;
}

.bird-2 {
  top: 60px;
  left: -80px;
  animation-duration: 30s;
  animation-delay: 3s;
}

.bird-3 {
  top: 90px;
  left: -120px;
  animation-duration: 28s;
  animation-delay: 7s;
}

.bird-4 {
  top: 45px;
  left: -150px;
  animation-duration: 32s;
  animation-delay: 5s;
}

.bird-5 {
  top: 75px;
  left: -200px;
  animation-duration: 35s;
  animation-delay: 10s;
}

/* Bird body and wings */
.bird-body {
  position: absolute;
  width: 7px;
  height: 8px;
  background: #333;
  border-radius: 50%;
  left: 7px;
  top: 5px;
}

.bird-wing {
  position: absolute;
  width: 30px;
  height: 10px;
  background: #333;
  border-radius: 50%;
  top: 2px;
}

.bird-wing-left {
  left: 2px;
  transform-origin: right center;
  animation: flapLeft 0.4s infinite alternate;
}

.bird-wing-right {
  right: 2px;
  transform-origin: left center;
  animation: flapRight 0.4s infinite alternate;
}

.bird-tail {
  position: absolute;
  width: 0;
  height: 0;
  border-left: 6px solid transparent;
  border-right: 6px solid transparent;
  border-top: 8px solid #333;
  top: 10px;
  left: -4px;
}

/* Bird flapping animations */
@keyframes flapLeft {
  0% { transform: rotate(0deg) scaleY(1); }
  100% { transform: rotate(30deg) scaleY(0.8); }
}

@keyframes flapRight {
  0% { transform: rotate(0deg) scaleY(1); }
  100% { transform: rotate(-30deg) scaleY(0.8); }
}

@keyframes birdFly {
  0% { 
    transform: translateX(0) translateY(0) rotate(0deg);
  }
  20% {
    transform: translateX(20vw) translateY(-15px) rotate(5deg);
  }
  40% {
    transform: translateX(40vw) translateY(10px) rotate(0deg);
  }
  60% {
    transform: translateX(60vw) translateY(-20px) rotate(-5deg);
  }
  80% {
    transform: translateX(80vw) translateY(5px) rotate(0deg);
  }
  100% { 
    transform: translateX(100vw) translateY(0) rotate(0deg);
  }
}

/* REALISTIC AEROPLANE */
.aeroplane-container {
  position: absolute;
  top: 60px;
  width: 100%;
  height: 120px;
  z-index: 3;
  pointer-events: none;
}

.aeroplane {
  position: absolute;
  left: -200px;
  top: 20px;
  width: 220px;
  height: 60px;
  animation: planeFly 20s linear infinite;
}

/* Body */
.plane-body {
  position: absolute;
  width: 220px;
  height: 30px;
  background: linear-gradient(to bottom, #eee, #bbb);
  border-radius: 10px 60px 60px 20px;
  top: 10px;
  left: 10px;
}

/* Nose */
.plane-nose {
  position: absolute;
  width: 30px;
  height: 40px;
  background: #ddd;
  border-radius: 50% 0 0 50%;
  left: -20px;
}

/* Tail */
.plane-tail {
  position: absolute;
  width: 30px;
  height: 350px;
  background: #aaa;
  right: -10px;
  top: 10px;
  border-radius: 0 -10px -30px 0;
}

/* Top wing */
.plane-wing {
  position: absolute;
  width: 80px;
  height: 20px;
  background: #999;
  top: 40px;
  left: 70px;
  transform: skewX(-20deg);
  border-radius: 5px;
}

/* Tail wing */
.plane-tail-wing {
  position: absolute;
  width: 40px;
  height: 12px;
  background: #999;
  right: 70px;
  top: 30px;
  transform: skewX(-20deg);
  border-radius: 4px;
}

/* Engine */
.plane-engine {
  position: absolute;
  width: 20px;
  height: 20px;
  background: #555;
  border-radius: 50%;
  top: 42px;
  left: 100px;
}

/* Windows */
.plane-window {
  position: absolute;
  width: 8px;
  height: 8px;
  background: #87ceeb;
  border-radius: 50%;
  top: 18px;
}

.w1 { left: 50px; }
.w2 { left: 65px; }
.w3 { left: 80px; }
.w4 { left: 95px; }

/* Shadow */
.aeroplane-shadow {
  position: absolute;
  width: 180px;
  height: 10px;
  background: rgba(0,0,0,0.2);
  border-radius: 50%;
  top: 90px;
  left: -200px;
  animation: planeFly 22s linear infinite;
  filter: blur(4px);
}

/* Smooth flight path */
@keyframes planeFly {
  0%   { transform: translateX(0) translateY(0) rotate(0deg); }
  25%  { transform: translateX(25vw) translateY(-10px) rotate(-2deg); }
  50%  { transform: translateX(50vw) translateY(0) rotate(0deg); }
  75%  { transform: translateX(75vw) translateY(8px) rotate(1deg); }
  100% { transform: translateX(110vw) translateY(0) rotate(0deg); }
}


/* Simple shadow */
.aeroplane-shadow {
  position: absolute;
  width: 90px;
  height: 8px;
  background: rgba(0,0,0,0.15);
  border-radius: 50%;
  filter: blur(3px);
  top: 40px;
  left: 15px;
  animation: planeFly 20s linear infinite;
  animation-delay: 1s;
  opacity: 0.3;
}
</style>
</head>

<body>
<div class="scene">

  <div class="text">
    <h1 class="r1">Hi Sandesh</h1>
    <h1 class="r2">Welcome to web, I'm Tomcat</h1>
    <h1 class="r3">You have successfully deployed your application</h1>
    <h1 class="r4">Congratulations</h1>
  </div>

  <div class="sun"></div>
  
<div class="aeroplane-container">
  <div class="aeroplane">
    <div class="plane-body">
      <div class="plane-nose"></div>
      <div class="plane-tail"></div>
      <div class="plane-wing"></div>
      <div class="plane-tail-wing"></div>
      <div class="plane-engine"></div>

      <div class="plane-window w1"></div>
      <div class="plane-window w2"></div>
      <div class="plane-window w3"></div>
      <div class="plane-window w4"></div>
    </div>
  </div>

  <div class="aeroplane-shadow"></div>
</div>

  
  <!-- Clouds -->
  <div class="clouds-container">
    <div class="cloud cloud-1"></div>
    <div class="cloud cloud-2"></div>
    <div class="cloud cloud-3"></div>
  </div>
  
  <!-- Birds -->
  <div class="birds-container">
    <div class="bird bird-1">
      <div class="bird-wing bird-wing-left"></div>
      <div class="bird-body"></div>
      <div class="bird-wing bird-wing-right"></div>
      <div class="bird-tail"></div>
    </div>
    <div class="bird bird-2">
      <div class="bird-wing bird-wing-left"></div>
      <div class="bird-body"></div>
      <div class="bird-wing bird-wing-right"></div>
      <div class="bird-tail"></div>
    </div>
    <div class="bird bird-3">
      <div class="bird-wing bird-wing-left"></div>
      <div class="bird-body"></div>
      <div class="bird-wing bird-wing-right"></div>
      <div class="bird-tail"></div>
    </div>
    <div class="bird bird-4">
      <div class="bird-wing bird-wing-left"></div>
      <div class="bird-body"></div>
      <div class="bird-wing bird-wing-right"></div>
      <div class="bird-tail"></div>
    </div>
    <div class="bird bird-5">
      <div class="bird-wing bird-wing-left"></div>
      <div class="bird-body"></div>
      <div class="bird-wing bird-wing-right"></div>
      <div class="bird-tail"></div>
    </div>
  </div>

  <div class="dunes"></div>

  <!-- Palms -->
  <div class="palms">
    <div class="palm" style="left:10%"></div>
    <div class="palm" style="left:25%"></div>
    <div class="palm" style="left:40%"></div>
    <div class="palm" style="left:60%"></div>
    <div class="palm" style="left:80%"></div>
    <div class="palm" style="left:110%"></div>
    <div class="palm" style="left:130%"></div>
    <div class="palm" style="left:150%"></div>
    <div class="palm" style="left:170%"></div>
  </div>

  <!-- Bushes -->
  <div class="bushes">
    <div class="bush" style="left:5%"></div>
    <div class="bush" style="left:15%"></div>
    <div class="bush" style="left:30%"></div>
    <div class="bush" style="left:50%"></div>
    <div class="bush" style="left:65%"></div>
    <div class="bush" style="left:80%"></div>
    <div class="bush" style="left:105%"></div>
    <div class="bush" style="left:120%"></div>
    <div class="bush" style="left:140%"></div>
    <div class="bush" style="left:165%"></div>
  </div>

  <div class="road"></div>

  <!-- Military Tank -->
  <div class="tank-group">
    <div class="tank tank-movement">
      <div class="tank-shadow"></div>
      <div class="tread">
        <div class="tread-pattern tread-move"></div>
      </div>
      
      <div class="hull"></div>
      <div class="turret"></div>
      <div class="gun"></div>
      <div class="muzzle"></div>
      <div class="hatch"></div>
      <div class="commander"></div>
      <div class="commander-head"></div>
      
      <div class="wheel wheel-1"></div>
      <div class="wheel wheel-2"></div>
      <div class="wheel wheel-3"></div>
      <div class="wheel wheel-4"></div>
      <div class="wheel wheel-5"></div>
      <div class="wheel wheel-6"></div>
      
      <div class="exhaust"></div>
      <div class="smoke"></div>
      <div class="headlight"></div>
      
      <!-- Flag Pole -->
     <div class="flag-pole"></div>
      
      <!-- Flag Container - Now properly attached to pole -->
      <div class="flag-container-left">
        <div class="flag-left">
          <div class="chakra-container-left">
            <div class="chakra-left">
              <div class="chakra-circle-left"></div>
              <!-- 24 spokes - now properly visible -->
              <div class="spoke-left" style="--i:0"></div>
              <div class="spoke-left" style="--i:1"></div>
              <div class="spoke-left" style="--i:2"></div>
              <div class="spoke-left" style="--i:3"></div>
              <div class="spoke-left" style="--i:4"></div>
              <div class="spoke-left" style="--i:5"></div>
              <div class="spoke-left" style="--i:6"></div>
              <div class="spoke-left" style="--i:7"></div>
              <div class="spoke-left" style="--i:8"></div>
              <div class="spoke-left" style="--i:9"></div>
              <div class="spoke-left" style="--i:10"></div>
              <div class="spoke-left" style="--i:11"></div>
              <div class="spoke-left" style="--i:12"></div>
              <div class="spoke-left" style="--i:13"></div>
              <div class="spoke-left" style="--i:14"></div>
              <div class="spoke-left" style="--i:15"></div>
              <div class="spoke-left" style="--i:16"></div>
              <div class="spoke-left" style="--i:17"></div>
              <div class="spoke-left" style="--i:18"></div>
              <div class="spoke-left" style="--i:19"></div>
              <div class="spoke-left" style="--i:20"></div>
              <div class="spoke-left" style="--i:21"></div>
              <div class="spoke-left" style="--i:22"></div>
              <div class="spoke-left" style="--i:23"></div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

</div>
</body>
</html>
