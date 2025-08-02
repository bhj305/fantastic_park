<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
	<html>
	<head>
		<meta charset="UTF-8">
		<title>Fantastic Park</title>
	</head>
	<body>
		<h2 style="color: #696e87">자원예약</h2>
		<input type="date" id="date"><br/>
		<script>
			document.getElementById('date').value = new Date().toISOString().substring(0, 10);
		</script>
		
		<h3 style="color: #696e87">시간 선택</h3>
		<c:choose>
	       	<c:when test="${ empty timeSlot }">
	       	<tr>
	            <td colspan="5" align="center">
	                등록된 자원이 없습니다.
	            </td>
	        </tr>
	       	</c:when>
	       	<c:otherwise> 
	       		<c:forEach items="${ timeSlot }" var="row" varStatus="loop">
	        		<input type="checkbox"> ${ row }
	       		</c:forEach>
	       	</c:otherwise>
	        </c:choose>
	</body>
</html>