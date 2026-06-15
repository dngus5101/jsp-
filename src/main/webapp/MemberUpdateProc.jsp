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
	<jsp:useBean id="mbean" class="model.BoardBean">
		<jsp:setProperty name="mbean" property="*"/>
	</jsp:useBean>

	<%
		String id = request.getParameter("id");
		String pass1Str = request.getParameter("pass1");
		int checkPass = Integer.parseInt(request.getParameter("checkPass"));
		String gender = request.getParameter("gender");
		String[] hobbies = request.getParameterValues("hobby");
		String hobbyStr = "";
		if(hobbies != null) {
			for(int i=0; i<hobbies.length; i++) {
				if(i > 0) hobbyStr += ",";
				hobbyStr += hobbies[i];
			}
		}
		mbean.setGender(gender);
		mbean.setHobby(hobbyStr);
		MemberDAO mdao = new MemberDAO();
		int pass = mdao.getPass(id);
		if(checkPass == pass) {
			if(pass1Str == null || pass1Str.equals("")) {
				mbean.setPass1(pass);
			}
			mdao.updateMember(mbean);
			response.sendRedirect("MemberList.jsp");
		} else {
	%>
	<script>
		alert("비밀번호가 일치하지 않습니다.");
		history.go(-1);
	</script>
	<%
		}
	%>

</body>
</html>
