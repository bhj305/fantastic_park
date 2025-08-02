<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Fantastic Park</title>

	<style>
		body {
			background-color: #f8f9fa;
			font-family: 'Segoe UI', sans-serif;
		}

		h2 {
			color: #d63384;
			margin-top: 30px;
			margin-bottom: 20px;
			font-weight: 600;
		}

		.form-section {
			background-color: white;
			padding: 30px;
			border-radius: 8px;
			box-shadow: 0 2px 8px rgba(0,0,0,0.05);
			margin-top: 20px;
		}

		.table td {
			vertical-align: middle;
			padding: 12px;
			font-size: 15px;
		}

		.table input[type="text"],
		.table select,
		.table textarea {
			width: 95%;
			padding: 8px;
			border: 1px solid #ced4da;
			border-radius: 4px;
			font-size: 14px;
		}

		.table select {
			height: 38px;
		}

		.btn-custom {
			background-color: #d63384;
			border: none;
			color: white;
			padding: 8px 18px;
			margin: 0 5px;
			font-size: 14px;
			border-radius: 4px;
			transition: background-color 0.3s ease;
		}

		.btn-custom:hover {
			background-color: #c22e77;
		}

		.btn-reset {
			background-color: #6c757d;
		}

		.btn-reset:hover {
			background-color: #5a6268;
		}
	</style>
</head>

<body>
	<%@ include file = "../../link.jsp" %>
	<%@ include file = "sidebar.jsp" %>

	<div class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
		<h2>자원 추가 화면 (관리자)</h2>

		<div class="form-section">
			<form name="writeFrm" method="post" enctype="multipart/form-data"
				action="./lectureUploadProc" onsubmit="return validateForm(this);">

				<table class="table caption-top">
				    <tr>
				        <td width="20%"><strong>자원 종류</strong></td>
				        <td>
				            <select name="category">
				            	<option value="회의실">회의실</option>
				            	<option value="차량">차량</option>
				            	<option value="IT장비">IT장비</option>
				            </select>
				        </td>
				    </tr>

				    <tr>
				        <td><strong>자원명</strong></td>
				        <td>
				            <input type="text" name="resource_name"/>
				        </td>
				    </tr>

				    <tr>
				        <td><strong>자원 설명</strong></td>
				        <td>
				        	<textarea name="resource_description"></textarea>
				        </td>
				    </tr>

				    <tr>
				        <td><strong>사용 여부</strong></td>
				        <td>
				            <select name="resource_enable">
				            	<option value="사용">사용</option>
				            	<option value="미사용">미사용</option>
				            </select>
				        </td>
				    </tr>

				    <tr>
				        <td colspan="2" align="center">
				            <button class="btn btn-custom" type="submit">작성 완료</button>
				            <button class="btn btn-reset btn-custom" type="reset">RESET</button>
				            <button class="btn btn-custom" type="button" onclick="location.href='resourceMain';">
				                목록 바로가기
				            </button>
				        </td>
				    </tr>
				</table>
			</form>
		</div>
	</div>
</body>
</html>
