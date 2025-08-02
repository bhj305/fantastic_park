<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <title>Fantastic Park</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet" 
          integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">

    <!-- Google Font (선택) -->
    <link href="https://fonts.googleapis.com/css2?family=Pretendard&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Pretendard', 'Noto Sans KR', sans-serif;
            background: linear-gradient(to right, #fdfbfb, #ebedee);
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            margin: 0;
        }

        .main {
            background-color: white;
            padding: 40px 30px;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px;
        }

        h1 {
            text-align: center;
            margin-bottom: 30px;
            color: #6C63FF;
            font-weight: bold;
        }

        .form-control {
            border-radius: 8px;
        }

        .btn-success {
            background-color: #6C63FF;
            border: none;
        }

        .btn-success:hover {
            background-color: #5a52d4;
        }

        .form-floating label {
            color: #777;
        }

        p {
            color: red;
            font-size: 0.9rem;
            margin-bottom: 10px;
        }
    </style>
</head>

<body>
    <div class="main">
        <h1>Fantastic Park</h1>

        <c:if test="${empty user_id }" var="loginResult">
            <c:if test="${param.error != null}">
                <p>
                    로그인 오류! <br />
                    ${errorMsg}
                </p>
            </c:if>

            <form action="/myLoginAction.do" method="post">
                <div class="form-floating mb-3">
                    <input type="text" class="form-control" id="user_id" name="my_id" placeholder="아이디">
                    <label for="user_id">아이디</label>
                </div>

                <div class="form-floating mb-3">
                    <input type="password" class="form-control" id="user_pwd" name="my_pass" placeholder="비밀번호">
                    <label for="user_pwd">비밀번호</label>
                </div>

                <div class="d-grid">
                    <button type="submit" class="btn btn-success">로그인</button>
                </div>
            </form>
        </c:if>
    </div>
</body>
</html>
