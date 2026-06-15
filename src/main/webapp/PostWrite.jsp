<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
</head>
<body>

<%
	String loginId = (String)session.getAttribute("loginId");
	if(loginId == null) {
%>
<script>
	alert("로그인 후 이용해주세요.");
	location.href = "LoginForm.jsp";
</script>
<%
		return;
	}
%>

<div class="container">
	<h2>게시글 작성</h2>
	<form action="PostWriteProc.jsp" method="post">
		<table class="table">
			<tr>
				<td width="150" align="center">제목</td>
				<td><input type="text" name="title" class="form-control"></td>
			</tr>
			<tr>
				<td width="150" align="center">내용</td>
				<td><textarea name="content" rows="8" class="form-control"></textarea></td>
			</tr>
		</table>
		<input type="submit" value="등록" class="btn btn-primary">
		<button type="button" onclick="location.href='PostList.jsp'" class="btn btn-default">목록</button>
	</form>
</div>

</body>
</html>
