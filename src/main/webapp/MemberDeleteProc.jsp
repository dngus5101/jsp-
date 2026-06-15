<%@page import="model.MemberDAO"%>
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
		String id = request.getParameter("id");
		String pass1Str = request.getParameter("pass1");
		if(pass1Str == null || pass1Str.equals("")) {
	%>
	<script>
		alert("비밀번호를 입력해주세요.");
		history.go(-1);
	</script>
	<%
		} else {
		int pass1 = Integer.parseInt(pass1Str);
		MemberDAO mdao = new MemberDAO();
		if(mdao.getPass(id) == pass1) {
			mdao.deleteMember(id);
			response.sendRedirect("MemberList.jsp");
		} else {
	%>
	<script>
		alert("비밀번호가 일치하지 않습니다.");
		history.go(-1);
	</script>
	<%
		}
		}
	%>

</body>
</html>
