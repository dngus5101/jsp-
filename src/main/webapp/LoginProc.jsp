<%@page import="model.MemberDAO"%>
<%@page import="model.BoardBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.Cookie" %>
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
		int pass1 = Integer.parseInt(request.getParameter("pass1"));
		String saveId = request.getParameter("saveId");
		MemberDAO mdao = new MemberDAO();
		BoardBean mbean = mdao.oneSelectMember(id);

		if(mbean.getId() != null && mdao.getPass(id) == pass1) {
			session.setAttribute("loginId", id);

			if(saveId != null) {
				Cookie c = new Cookie("savedId", id);
				c.setMaxAge(60*60*24*7);
				response.addCookie(c);
			} else {
				Cookie c = new Cookie("savedId", "");
				c.setMaxAge(0);
				response.addCookie(c);
			}

			response.sendRedirect("index.jsp");
		} else {
	%>
	<script>
		alert("아이디 또는 비밀번호가 일치하지 않습니다.");
		location.href = "LoginForm.jsp";
	</script>
	<%
		}
	%>

</body>
</html>
