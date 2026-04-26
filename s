<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<style>
body { margin:0; overflow:hidden; background:black; }
#player {
  width:20px;
  height:20px;
  background:lime;
  position:absolute;
}
.enemy {
  width:20px;
  height:20px;
  background:red;
  position:absolute;
}
</style>
</head>
<body>

<div id="player"></div>

<script>
const player = document.getElementById("player");

document.addEventListener("mousemove", e => {
  player.style.left = e.clientX + "px";
  player.style.top = e.clientY + "px";
});

function spawnEnemy(){
  let enemy = document.createElement("div");
  enemy.className = "enemy";
  enemy.style.left = Math.random()*window.innerWidth + "px";
  enemy.style.top = "0px";
  document.body.appendChild(enemy);

  let speed = 2 + Math.random()*3;

  function fall(){
    let top = parseFloat(enemy.style.top);
    enemy.style.top = top + speed + "px";

    let px = player.offsetLeft;
    let py = player.offsetTop;

    if(Math.abs(px - enemy.offsetLeft) < 20 &&
       Math.abs(py - enemy.offsetTop) < 20){
      alert("Game Over!");
      location.reload();
    }

    if(top < window.innerHeight){
      requestAnimationFrame(fall);
    } else {
      enemy.remove();
    }
  }

  fall();
}

setInterval(spawnEnemy,1000);
</script>

</body>
</html>
