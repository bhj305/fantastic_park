<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<meta name="viewport" content="width=device-width, initial-scale=1">
		<title>Fantastic Park</title>
		<style>
	        * {
	            margin: 0;
	            padding: 0;
	            box-sizing: border-box;
	        }
	        body {
	            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	            /* background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); */
	            min-height: 100vh;
	            color: #333;
	        }
	        .container {
	            max-width: 1200px;
	            margin: 0 auto;
	            padding: 2rem;
	        }
	
	        .welcome-section {
	            text-align: center;
	            margin-bottom: 3rem;
	            color: white;
	        }
	
	        .welcome-title {
	            font-size: 3rem;
	            font-weight: bold;
	            color: black;
	            margin-bottom: 1rem;
	            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
	        }
	
	        .welcome-subtitle {
	            font-size: 1.2rem;
	            opacity: 0.9;
	            margin-bottom: 2rem;
	        }
	
	        .dashboard-grid {
	            display: grid;
	            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
	            gap: 2rem;
	            margin-bottom: 3rem;
	        }
	
	        .dashboard-card {
	            background: rgba(255, 255, 255, 0.95);
	            backdrop-filter: blur(10px);
	            border-radius: 20px;
	            padding: 2rem;
	            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
	            border: 1px solid rgba(255, 255, 255, 0.2);
	            transition: all 0.3s ease;
	        }
	
	        .dashboard-card:hover {
	            transform: translateY(-10px);
	            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
	        }
	
	        .card-icon {
	            width: 60px;
	            height: 60px;
	            border-radius: 15px;
	            display: flex;
	            align-items: center;
	            justify-content: center;
	            font-size: 1.5rem;
	            margin-bottom: 1rem;
	        }
	
	        .card-title {
	            font-size: 1.3rem;
	            font-weight: bold;
	            margin-bottom: 0.5rem;
	            color: #333;
	        }
	
	        .card-description {
	            color: #666;
	            line-height: 1.6;
	            margin-bottom: 1rem;
	        }
	
	        .card-button {
	            background: linear-gradient(45deg, #667eea, #764ba2);
	            color: white;
	            border: none;
	            padding: 0.8rem 1.5rem;
	            border-radius: 10px;
	            font-weight: 500;
	            cursor: pointer;
	            transition: all 0.3s ease;
	            text-decoration: none;
	            display: inline-block;
	        }
	
	        .card-button:hover {
	            transform: translateY(-2px);
	            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
	        }
	
	        .quick-stats {
	            display: grid;
	            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
	            gap: 1.5rem;
	            margin-bottom: 3rem;
	        }
	
	        .stat-card {
	            background: rgba(255, 255, 255, 0.95);
	            backdrop-filter: blur(10px);
	            border-radius: 15px;
	            padding: 1.5rem;
	            text-align: center;
	            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
	        }
	
	        .stat-number {
	            font-size: 2rem;
	            font-weight: bold;
	            color: #667eea;
	            margin-bottom: 0.5rem;
	        }
	
	        .stat-label {
	            color: #666;
	            font-size: 0.9rem;
	        }
	
	        .announcements {
	            background: rgba(255, 255, 255, 0.95);
	            backdrop-filter: blur(10px);
	            border-radius: 20px;
	            padding: 2rem;
	            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
	        }
	
	        .announcements h3 {
	            color: #333;
	            margin-bottom: 1rem;
	            font-size: 1.3rem;
	        }
	
	        .announcement-item {
	            padding: 1rem;
	            border-left: 4px solid #667eea;
	            background: rgba(102, 126, 234, 0.05);
	            margin-bottom: 1rem;
	            border-radius: 0 10px 10px 0;
	        }
	
	        .announcement-date {
	            color: #999;
	            font-size: 0.8rem;
	            margin-bottom: 0.5rem;
	        }
	
	        .floating-elements {
	            position: fixed;
	            top: 0;
	            left: 0;
	            width: 100%;
	            height: 100%;
	            pointer-events: none;
	            z-index: -1;
	        }
	
	        .floating-circle {
	            position: absolute;
	            border-radius: 50%;
	            background: rgba(255, 255, 255, 0.1);
	            animation: float 6s ease-in-out infinite;
	        }
	
	        .floating-circle:nth-child(1) {
	            width: 80px;
	            height: 80px;
	            top: 20%;
	            left: 10%;
	            animation-delay: 0s;
	        }
	
	        .floating-circle:nth-child(2) {
	            width: 120px;
	            height: 120px;
	            top: 60%;
	            right: 10%;
	            animation-delay: 2s;
	        }
	
	        .floating-circle:nth-child(3) {
	            width: 60px;
	            height: 60px;
	            bottom: 20%;
	            left: 20%;
	            animation-delay: 4s;
	        }
	
	        @keyframes float {
	            0%, 100% { transform: translateY(0px); }
	            50% { transform: translateY(-20px); }
	        }
	
	        @media (max-width: 768px) {
	            .navbar {
	                padding: 1rem;
	            }
	            
	            .nav-links {
	                gap: 1rem;
	            }
	            
	            .welcome-title {
	                font-size: 2rem;
	            }
	            
	            .dashboard-grid {
	                grid-template-columns: 1fr;
	            }
	        }
	    </style>
	</head>
	<body>
		<%@ include file = "link.jsp" %>
		
    <div class="container">
        <div class="welcome-section">
            <h1 class="welcome-title">🎪 환영합니다!</h1>
            <p class="welcome-subtitle">Fantastic Park 그룹웨어에서 효율적인 업무를 시작하세요</p>
        </div>

<!--         <div class="quick-stats">
            <div class="stat-card">
                <div class="stat-number">1,247</div>
                <div class="stat-label">오늘 방문객</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">89</div>
                <div class="stat-label">직원 출근</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">15</div>
                <div class="stat-label">운영 중인 놀이기구</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">3</div>
                <div class="stat-label">진행중인 이벤트</div>
            </div>
        </div> -->

        <div class="dashboard-grid">
            <div class="dashboard-card">
                <div class="card-icon" style="background: linear-gradient(45deg, #ff6b6b, #ff8e8e);">
                    📅
                </div>
                <h3 class="card-title">자원 예약 관리</h3>
                <p class="card-description">회의실, 장비, 차량 등의 자원을 효율적으로 예약하고 관리하세요. 실시간 예약 현황을 확인할 수 있습니다.</p>
                <a href="userResourceMain" class="card-button">예약 관리</a>
            </div>
<!-- 
            <div class="dashboard-card">
                <div class="card-icon" style="background: linear-gradient(45deg, #4ecdc4, #44a08d);">
                    👥
                </div>
                <h3 class="card-title">조직도 관리</h3>
                <p class="card-description">부서별 직원 정보와 연락처를 확인하고, 조직 구조를 한눈에 파악할 수 있습니다.</p>
                <a href="#" class="card-button">조직도 보기</a>
            </div>

            <div class="dashboard-card">
                <div class="card-icon" style="background: linear-gradient(45deg, #feca57, #ff9ff3);">
                    📊
                </div>
                <h3 class="card-title">운영 현황</h3>
                <p class="card-description">놀이공원의 실시간 운영 현황과 방문객 통계를 확인하고 분석할 수 있습니다.</p>
                <a href="#" class="card-button">현황 보기</a>
            </div>

            <div class="dashboard-card">
                <div class="card-icon" style="background: linear-gradient(45deg, #a8edea, #fed6e3);">
                    🎪
                </div>
                <h3 class="card-title">이벤트 관리</h3>
                <p class="card-description">특별 이벤트와 프로모션을 계획하고 관리하여 더 많은 방문객들에게 즐거움을 선사하세요.</p>
                <a href="#" class="card-button">이벤트 관리</a>
            </div>

            <div class="dashboard-card">
                <div class="card-icon" style="background: linear-gradient(45deg, #667eea, #764ba2);">
                    🛡️
                </div>
                <h3 class="card-title">안전 관리</h3>
                <p class="card-description">놀이기구 점검 일정과 안전 관리 현황을 체크하여 안전한 놀이공원을 운영하세요.</p>
                <a href="#" class="card-button">안전 점검</a>
            </div>

            <div class="dashboard-card">
                <div class="card-icon" style="background: linear-gradient(45deg, #f093fb, #f5576c);">
                    💼
                </div>
                <h3 class="card-title">인사 관리</h3>
                <p class="card-description">직원 근무 일정, 급여, 휴가 등의 인사 관련 업무를 효율적으로 처리하세요.</p>
                <a href="#" class="card-button">인사 관리</a>
            </div> -->
        </div>
<!-- 
        <div class="announcements">
            <h3>📢 공지사항</h3>
            <div class="announcement-item">
                <div class="announcement-date">2025.08.01</div>
                <div>여름 시즌 특별 이벤트 준비 관련 전체 직원 회의가 8월 5일 오후 2시에 예정되어 있습니다.</div>
            </div>
            <div class="announcement-item">
                <div class="announcement-date">2025.07.30</div>
                <div>신규 놀이기구 '스카이 코스터' 안전 점검이 완료되어 8월 10일부터 정식 운영 예정입니다.</div>
            </div>
            <div class="announcement-item">
                <div class="announcement-date">2025.07.28</div>
                <div>여름휴가 신청은 8월 15일까지 인사팀에 제출해 주시기 바랍니다.</div>
            </div>
        </div> -->
	</body>
</html>