<template> 
  <!-- Кнопка 8-968-446-49-44-->
  <div class="c-rng">
    <!--  <strong>8-968-446-49-44</strong> -->
    <a href="tel:+79684464944" ping><strong>+7(968)446-49-44</strong></a>
  </div>
</template>

<script>
export default {
  name: 'PhoneManager',
  props: {
    msg: String
  }
}
</script>

<style scoped>

  .c-rng {
    margin-top: 30px;
    margin-bottom: 30px;
  }

  .c-rng a {
    /*color: aliceblue; */
    /*color: black; */
    border-radius: 12px;
    padding: 14px;
    text-decoration: none;
    color: aliceblue;
    background-color: rgb(28, 214, 243);
    /*background-color: rgb(181, 7, 155);*/
    /*background-color: rgb(243, 109, 47);*/
    animation: changeColor 4.8s linear infinite;
    /* position: relative; */
    /* z-index: 99; */

  }

  /* Keyframes */
@keyframes changeColor {


  from {
    background-color: #0546a7;;
    width: 260px;
  }
 
  to {
    background-color: #013075;
    width: 250px;
  }
}


</style>