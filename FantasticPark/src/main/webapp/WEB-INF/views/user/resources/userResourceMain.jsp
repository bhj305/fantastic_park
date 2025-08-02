<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Fantastic Park</title>

	<style>
		body {
			background-color: #f9f9fb;
			font-family: 'Segoe UI', sans-serif;
		}

		h2 {
			color: #d63384;
			margin-top: 30px;
			margin-bottom: 20px;
			font-weight: 600;
		}

		.search-form {
			background-color: white;
			padding: 15px 20px;
			border-radius: 6px;
			box-shadow: 0 1px 4px rgba(0,0,0,0.05);
			margin-bottom: 20px;
		}

		.search-form select,
		.search-form input[type="text"] {
			padding: 6px 10px;
			border: 1px solid #ccc;
			border-radius: 4px;
			font-size: 14px;
			margin-right: 8px;
		}

		.search-form input[type="submit"] {
			background-color: #d63384;
			color: white;
			border: none;
			padding: 6px 12px;
			border-radius: 4px;
			cursor: pointer;
			font-size: 14px;
		}

		.search-form input[type="submit"]:hover {
			background-color: #c22e77;
		}

		table.table {
			background-color: white;
			border-collapse: collapse;
			border-radius: 6px;
			overflow: hidden;
			box-shadow: 0 2px 6px rgba(0,0,0,0.05);
			font-size: 14px;
		}

		table th, table td {
			text-align: center;
			padding: 10px;
			border: 1px solid #dee2e6;
		}

		table th {
			background-color: #f4d7e3;
			color: #333;
		}

		table tr:hover {
			background-color: #fff0f7;
		}

		input[type="checkbox"] {
			width: 20px;
			height: 20px;
			appearance: none;
			-webkit-appearance: none;
			background-color: #e0e0e0;
			border: 1px solid #ccc;
			border-radius: 3px;
			cursor: pointer;
			position: relative;
			zoom: 1.3;
		}

		input[type="checkbox"]:hover {
			border-color: #d63384;
		}

		input[type="checkbox"]:checked {
			background-color: #CA9BF7;
			border: 1px solid #CA9BF7;
		}

		input[type="checkbox"]:checked::after {
			content: "";
			position: absolute;
			left: 5px;
			top: 1px;
			width: 6px;
			height: 12px;
			border: solid white;
			border-width: 0 2px 2px 0;
			transform: rotate(45deg);
		}

		.pagination-row {
			text-align: right;
			margin-top: 20px;
			font-size: 14px;
			color: #777;
		}
		.custom-date {
		    padding: 8px 12px;
		    font-size: 16px;
		    border: 2px solid #CA9BF7;
		    border-radius: 6px;
		    background-color: #fdfaff;
		    color: #5e5e5e;
		    box-shadow: 0 2px 4px rgba(202, 155, 247, 0.3);
		    transition: all 0.2s ease-in-out;
		}
		
		.custom-date:focus {
		    outline: none;
		    border-color: #b873f7;
		    box-shadow: 0 0 5px rgba(186, 120, 247, 0.6);
		}
	</style>
</head>
<body>

	<%@ include file = "../../link.jsp" %>
	<%@ include file = "sidebar.jsp" %>

	<div class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
		<h2>자원예약 (사용자) 메인화면</h2>

		<!-- 검색 폼 -->
		<form method="get" action="userResourceMain" class="search-form">
			<select name="searchField">
				<option value="category">카테고리</option>
				<option value="resource_name">자원명</option>
			</select>
			<input type="text" name="searchKeyword" placeholder="검색어를 입력하세요" />
			<input type="submit" value="검색하기" />
		</form>

		<input type="date" id="date" class="custom-date"><br/>
		<script>
		    document.getElementById('date').value = new Date().toISOString().substring(0, 10);
		</script>
		<br/>
		<!-- 자원 예약 테이블 -->
		<table class="table caption-top">
			<tr>
				<th>카테고리</th>
				<th>자원명</th>
				<c:forEach var="i" begin="8" end="23">
					<th>${ i }시</th>
				</c:forEach>
			</tr>

			<c:choose>
				<c:when test="${ empty resourceLists }">
					<tr>
						<td colspan="18" style="text-align:center; padding: 30px; color: #999;">
							등록된 자원이 없습니다.
						</td>
					</tr>
				</c:when>
				<c:otherwise>
					<c:forEach items="${ resourceLists }" var="row">
						<tr>
							<td>${ row.category }</td>
							<td>${ row.resource_name }</td>
							<c:forEach var="i" begin="8" end="23">
								<td><input type="checkbox" name="resTime_${row.resource_code}_${i}" /></td>
							</c:forEach>
						</tr>
					</c:forEach>
				</c:otherwise>
			</c:choose>
		</table>

		<!-- 페이징 -->
		<div class="pagination-row">
			${ pagingImg }
		</div>
	</div>
</body>
</html>
