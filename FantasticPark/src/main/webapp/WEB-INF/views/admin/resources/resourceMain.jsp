<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Fantastic Park</title>
	<style type="text/css">
		body {
			background-color: #f9f9fb;
			font-family: 'Segoe UI', sans-serif;
		}

		h2 {
			margin-top: 30px;
			margin-bottom: 20px;
			color: #d63384;
			font-weight: 600;
		}

		.table {
			background-color: white;
			border-radius: 8px;
			overflow: hidden;
			box-shadow: 0 2px 4px rgba(0,0,0,0.05);
		}

		.table th {
			background-color: #f4d7e3;
			color: #333;
			text-align: center;
			vertical-align: middle;
		}

		.table td {
			text-align: center;
			vertical-align: middle;
		}

		.table tr:hover {
			background-color: #fff0f7;
		}

		.no-data {
			padding: 30px;
			color: #999;
			font-size: 16px;
		}

		.custom-pink-btn {
			background-color: #d63384;
			border-color: #d63384;
			color: #fff;
			margin-left: auto;
			margin-top: 10px;
		}

		.custom-pink-btn:hover {
			background-color: #c22e77;
			border-color: #c22e77;
		}

		.custom-pink-btn:focus {
			box-shadow: 0 0 0 0.25rem rgba(214, 51, 132, 0.5);
		}
	</style>
</head>

<body>
	<%@ include file = "../../link.jsp" %>
	<%@ include file = "sidebar.jsp" %>

	<div class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
		<h2>자원예약 (관리자) 메인화면</h2>

		<div class="pt-3">
			<table class="table caption-top">
				<tr>
					<th width="10%">번호</th>
		            <th width="10%">자원종류</th>
		            <th width="10%">자원코드</th>
		            <th width="20%">자원이름</th>
		            <th width="30%">자원설명</th>
		            <th width="*">사용여부</th>
		        </tr>

		        <c:choose>
		        	<c:when test="${ empty resources }">
		        	<tr>
			            <td colspan="6" class="no-data">
			                🚫 등록된 자원이 없습니다.
			            </td>
			        </tr>
		        	</c:when>
		        	<c:otherwise> 
		        		<c:forEach items="${ resources }" var="row" varStatus="loop">
			        		<tr>
				        		<td> 
					            <c:set var="vNum" value="${ maps.totalCount - 
					                (((maps.pageNum-1) * maps.pageSize)	+ loop.index)}" />
					            	${vNum}
					            </td>
					            <td>${ row.category }</td> 
					            <td>${ row.resource_code }</td> 
					            <td><a href="#">${ row.resource_name }</a></td>
					            <td>${ row.resource_description }</td> 
					            <td>${ row.resource_enable }</td> 
					        </tr>
		        		</c:forEach>
		        	</c:otherwise>
		        </c:choose>
			</table>
		</div>

		<!-- 페이징 및 자원 추가 버튼 -->
		<div class="pt-3 d-flex justify-content-between align-items-center">
			<div>
				${ pagingImg }
			</div>
		</div>
	</div>
</body>
</html>
