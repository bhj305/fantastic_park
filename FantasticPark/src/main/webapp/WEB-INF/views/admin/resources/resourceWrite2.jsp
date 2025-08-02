<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Fantastic Park</title>
	</head>
	<body>
		<%@ include file = "../../link.jsp" %>
		<%@ include file = "sidebar.jsp" %>
		<div class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
			<h2>자원 추가 화면(관리자)</h2>
			<form name="writeFrm" method="post" enctype="multipart/form-data"
				action="./lectureUploadProc" onsubmit="return validateForm(this);">
				<%-- <input type="hidden" name="user_id" value="${ profDTO.user_id }"> --%>
				<table class="table caption-top">
				    <tr>
				        <td>자원 종류</td>
				        <td>
				           <select name="category">
				           		<option value="회의실">회의실</option>
				           		<option value="차량">차량</option>
				           		<option value="IT장비">IT장비</option>
				           </select>
				        </td>
				    </tr>
				    <tr>
				        <td>자원명</td>
				        <td>
				            <input type="text" name="resource_name" style="width:90%;"/>
				        </td>
				    </tr>

				    <tr>
				        <td>자원 설명</td>
				        <td>
				        	<textarea name="resource_description" style="width:90%;height:100px;"></textarea>
				        </td>
				    </tr>
				    <tr>
				        <td>사용여부</td>
				        <td>
				           <select name="resource_enable">
				           		<option value="사용">사용
				           		<option value="미사용">미사용
				           </select>
				        </td>
				    </tr>
				    
				    <tr>
				        <td colspan="2" align="center">
				            <button class="btn btn-dark" type="submit">작성 완료</button>
				            <button class="btn btn-dark" type="reset">RESET</button>
				            <button class="btn btn-dark" type="button" onclick="location.href='resourceMain';">
				                목록 바로가기
				            </button>
				        </td>
				    </tr>
				    
				</table>    
			</form>
		</div>
	</body>
</html>