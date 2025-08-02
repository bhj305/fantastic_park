<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- Feather 아이콘 적용 (CDN) -->
<script src="https://unpkg.com/feather-icons"></script>

<style>
/* 사이드바 기본 레이아웃 */
.sidebar {
  height: 100vh;
  background: linear-gradient(to bottom, #fdfbfb, #ebedee); /* 밝고 산뜻한 색감 */
  border-right: 1px solid #ddd;
  padding-top: 20px;
  font-family: 'Segoe UI', sans-serif;
}

/* 메뉴 섹션 제목 */
.sidebar h3 {
  font-size: 20px;
  font-weight: bold;
  padding: 10px 20px;
  margin-bottom: 10px;
  color: #444;
  border-bottom: 2px solid #EEAECA;
}

/* 메뉴 아이템 */
.sidebar .nav-link {
  display: flex;
  align-items: center;
  padding: 10px 20px;
  color: #333;
  font-size: 16px;
  transition: background 0.2s, color 0.2s;
}

.sidebar .nav-link:hover {
  background-color: #EEAECA;
  color: white;
  font-weight: 600;
}

.sidebar .nav-link svg {
  margin-right: 10px;
  stroke: #999;
  transition: stroke 0.2s;
}

.sidebar .nav-link:hover svg {
  stroke: white;
}
</style>

<nav class="col-md-2 d-none d-md-block sidebar">
  <div class="sidebar-sticky">
    <ul class="nav flex-column">
      <li class="nav-item">
        <a class="nav-link active" href="#">
          <h3>🎠 자원 종류</h3>
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="#">
          <i data-feather="file"></i> 회의실
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="#">
          <i data-feather="shopping-cart"></i> 교육실
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="#">
          <i data-feather="users"></i> 차량
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="#">
          <i data-feather="bar-chart-2"></i> IT장비
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="#">
          <i data-feather="layers"></i> 기타
        </a>
      </li>
    </ul>
  </div>
</nav>

<script>
  feather.replace()  // Feather 아이콘 적용
</script>
