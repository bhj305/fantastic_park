<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>

<style>
.navbar-custom {
  background: linear-gradient(to right, #EEAECA, #94bbe9); /* 놀이공원 느낌 */
  border: none;
  border-radius: 0;
  font-family: 'Helvetica Neue', sans-serif;
}
.navbar-custom .navbar-brand {
  font-weight: bold;
  color: #fff !important;
  font-size: 22px;
}
.navbar-custom .nav > li > a {
  color: #fff !important;
  font-size: 16px;
}
.navbar-custom .nav > li > a:hover {
  background-color: rgba(255,255,255,0.2) !important;
  color: #000 !important;
}
.navbar-custom .active > a {
  background-color: rgba(255,255,255,0.3) !important;
  color: #000 !important;
}
</style>

<nav class="navbar navbar-custom">
  <div class="container-fluid">
    <div class="navbar-header">
      <a class="navbar-brand" href="/">
        🎡 Fantastic Park
      </a>
    </div>
    <ul class="nav navbar-nav">
      <li class="active"><a href="/"><span class="glyphicon glyphicon-home"></span> 홈</a></li>
      <li><a href="/admin/resourceMain"><span class="glyphicon glyphicon-tasks"></span> 자원예약 (관리자)</a></li>
      <li><a href="/userResourceMain"><span class="glyphicon glyphicon-calendar"></span> 자원예약-예약방법-다시생각해보기</a></li>
      <li><a href="#"><span class="glyphicon glyphicon-briefcase"></span> 조직도 (관리자)</a></li>
      <li><a href="#"><span class="glyphicon glyphicon-user"></span> 조직도 (사용자)</a></li>
    </ul>
  </div>
</nav>
