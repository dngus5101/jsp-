<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원 관리</title>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
</head>
<body>
<%
	String loginId = (String)session.getAttribute("loginId");
%>
<div class="container">
	<div class="jumbotron text-center" style="margin-top:30px;">
		<h2>회원 관리 프로그램</h2>
		<p>JSP + JDBC 회원 CRUD 포트폴리오</p>
		<%
			if(loginId != null) {
		%>
		<p class="text-info"><strong><%=loginId %></strong> 님 로그인 중</p>
		<%
			}
		%>
	</div>
	<div class="text-center">
		<a href="BoardWrite.jsp" class="btn btn-primary">회원가입</a>
		<a href="LoginForm.jsp" class="btn btn-success">로그인</a>
		<a href="MemberList.jsp" class="btn btn-info">회원목록</a>
		<a href="PostList.jsp" class="btn btn-warning">게시글 목록</a>
		<%
			if(loginId != null) {
		%>
		<a href="Logout.jsp" class="btn btn-default">로그아웃</a>
		<%
			}
		%>
	</div>
</div>
</body>
</html>
