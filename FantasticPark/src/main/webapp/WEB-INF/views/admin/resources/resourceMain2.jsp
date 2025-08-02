<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Fantastic Park</title>
		<style type="text/css">
		.custom-pink-btn {
		  background-color: #d63384; /* Bootstrap's default pink color */
		  border-color: #d63384;
		  color: #fff; /* White text for contrast */
		  margin-left:auto;
		}
		.custom-pink-btn:hover {
		  background-color: #c22e77; /* Slightly darker pink on hover */
		  border-color: #c22e77;
		}
		.custom-pink-btn:focus {
		  box-shadow: 0 0 0 0.25rem rgba(214, 51, 132, 0.5); /* Focus outline */
		}
		/* th{color: #025ae8} */
		</style>
	</head>
	<body>
		<%@ include file = "../../link.jsp" %>
		<%@ include file = "sidebar.jsp" %>
		<div class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
			<h2 style="color: #696e87">자원예약(관리자) 메인화면</h2>
			<div class="pt-3">
				
			</div>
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
				            <td colspan="5" align="center">
				                등록된 자원이 없습니다.
				            </td>
				        </tr>
			        	</c:when>
			        	<c:otherwise> 
			        		<c:forEach items="${ resources }" var="row" varStatus="loop">
				        		<tr >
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
				<table class="table caption-top">
			        <tr align="center">
			            <td>
			                ${ pagingImg }
			            </td>
			           <!--  <td width="200px">
			            	<button type="button" class="btn custom-pink-btn" onclick="location.href='/admin/adminResourceWrite.do'">자원추가</button>
			            </td> -->
			        </tr>
		   	 	</table>
			</div>
		</div>
	</body>
</html>