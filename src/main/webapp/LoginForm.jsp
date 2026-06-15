<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.Cookie" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>로그인</title>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
</head>
<body>
<%
	String savedId = "";
	Cookie[] cookies = request.getCookies();
	if(cookies != null) {
		for(int i=0; i<cookies.length; i++) {
			if(cookies[i].getName().equals("savedId")) {
				savedId = cookies[i].getValue();
			}
		}
	}
%>
<div class="container">
	<div class="row">
		<div class="col-md-4 col-md-offset-4">
			<h2 class="text-center">로그인</h2>
			<form action="LoginProc.jsp" method="post" class="form-horizontal">
				<div class="form-group">
					<label>아이디</label>
					<input type="text" name="id" class="form-control" value="<%=savedId %>">
				</div>
				<div class="form-group">
					<label>비밀번호</label>
					<input type="number" name="pass1" class="form-control">
				</div>
				<div class="form-group">
					<label><input type="checkbox" name="saveId"> 아이디 저장</label>
				</div>
				<input type="submit" value="로그인" class="btn btn-primary btn-block">
				<button type="button" onclick="location.href='index.jsp'" class="btn btn-default btn-block">메인</button>
			</form>
		</div>
	</div>
</div>
</body>
</html>
