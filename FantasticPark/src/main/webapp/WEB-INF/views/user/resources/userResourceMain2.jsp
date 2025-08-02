<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Fantastic Park</title>
		<style>
        .container {
            display: flex;
            flex-direction: column;
            align-items: center;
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
            zoom: 1.5;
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
            border-width: 0 3px 3px 0;
            transform: rotate(45deg);
        }
    </style>
    <script type="text/javascript">
	    /* function openChildPage() {
	     window.open("userResourceReservation", "_blank", "width=600,height=400");
	   } */
    </script>
	</head>
	<body>
		<%@ include file = "../../link.jsp" %>
		<%@ include file = "sidebar.jsp" %>
		<div class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
			<h2 style="color: #696e87">자원예약(사용자) 메인화면</h2>
			<!-- 검색 폼 -->
			<form method="get" action="userResourceMain">
			<table class="table caption-top">
			<tr>
				<td>
					<select name="searchField">
						<option value="category">카테고리</option>
						<option value="resource_name">자원명</option>
					</select>
					<input type="text" name="searchKeyword" />
					<input type="submit" value="검색하기" />
				</td>
			</tr>
			</table>		
			</form>
			
			
			<table class="table caption-top">
				<tr>
					<th>카테고리</th>
					<th>자원명</th>
					<c:forEach var="i" begin="8" end="23">
						<th>${ i }시</th>
					</c:forEach>
				</tr>
				
				<c:forEach items="${ resourceLists }" var="row" varStatus="loop">
					<tr>
						<td> ${ row.category }</td> 
						 <td>${ row.resource_name }</td> 
						<c:forEach var="i" begin="8" end="23">
							<td><input type="checkbox" id="${ i }"></td>
						</c:forEach>
					</tr>
				</c:forEach>
				
			</table>
			
			<%-- <div class="pt-3">
				<input type="date" id="date"><br/>
				<script>
					document.getElementById('date').value = new Date().toISOString().substring(0, 10);
				</script>
				<c:forEach var="i" begin="8" end="23">
	        		&nbsp;<label>${ i }시</label>
				</c:forEach>
				<br/>
				<table class="table">
					<tr>
						<th><c:forEach var="i" begin="8" end="23"> &nbsp;<label>${ i }시</label></c:forEach></th>
					</tr>
				</table>
				
				<c:choose>
		        	<c:when test="${ empty resourceLists }">
		        	<tr>
			            <td colspan="5" align="center">
			                등록된 자원이 없습니다.
			            </td>
			        </tr>
		        	</c:when>
		        	<c:otherwise> 
		        		<c:forEach items="${ resourceLists }" var="row" varStatus="loop">
			        		<table>
				        		<tr >
						            <td>${ row.resource_name }<td>
						           </tr>
						           <tr>
						            <td>
							            <c:forEach var="i" begin="8" end="23">
											<input type="checkbox" id="${ i }"><!--  onclick="openChildPage()" -->
										</c:forEach>
									</td>
						        </tr>
			        		</table>
		        		</c:forEach>
		        	</c:otherwise>
		         </c:choose>
			</div> --%>
			<table class="table caption-top">
		        <tr align="right">
		            <td>
		                ${ pagingImg }
		            </td>
		           <!--  <td width="200px">
		            	<button type="button" class="btn custom-pink-btn" onclick="location.href='/admin/adminResourceWrite.do'">자원추가</button>
		            </td> -->
		        </tr>
	   	 	</table>
		</div>
	</body>
</html>