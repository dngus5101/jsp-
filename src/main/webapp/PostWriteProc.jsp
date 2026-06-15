<%@page import="model.PostDAO"%>
<%@page import="model.PostBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<% request.setCharacterEncoding("UTF-8"); %>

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

	<jsp:useBean id="pbean" class="model.PostBean">
		<jsp:setProperty name="pbean" property="*"/>
	</jsp:useBean>

	<%
		pbean.setWriter(loginId);
		PostDAO pdao = new PostDAO();
		pdao.insertPost(pbean);
		response.sendRedirect("PostList.jsp");
	%>

</body>
</html>
