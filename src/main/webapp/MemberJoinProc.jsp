<%@page import="model.MemberDAO"%>
<%@page import="model.BoardBean"%>
<%@page import="javax.management.MBeanAttributeInfo"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<body>
	<%request.setCharacterEncoding("UTF-8"); %>
	

	<jsp:useBean id="mbean" class="model.BoardBean">
		<jsp:setProperty name="mbean" property="*" />
	</jsp:useBean>
	
	
		
	
	
	

	<%

	//데이터 베이스클래스 객체 생성
	String[] hobbies = request.getParameterValues("hobby");
	String hobbyStr = "";
	if(hobbies != null) {
		for(int i=0; i<hobbies.length; i++) {
			if(i > 0) hobbyStr += ",";
			hobbyStr += hobbies[i];
		}
	}
	mbean.setHobby(hobbyStr);

	MemberDAO mdao = new MemberDAO();
	mdao.insertMember(mbean);
	
	response.sendRedirect("MemberList.jsp");
	
	%>

	
		
</body>
</html>