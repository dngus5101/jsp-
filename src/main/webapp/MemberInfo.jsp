<%@page import="model.BoardBean"%>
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
	<!-- 0.memberlist에서 넘긴 id를 먼저 받아줌 데이터 베이스의 한사람의 ㅈ어보를 가져온다  -->
	<%
		String id = request.getParameter("id"); //멤버리스트에서 옴
		MemberDAO mdao = new MemberDAO();
		BoardBean mbean = mdao.oneSelectMember(id); //해당하는 id의 회원정보를
	
	%>
		<h2>회원 정보 보기</h2>
		<table width="300" border="1">	
			<tr height="50">
				<td align="center" width="150"> 아이디 </td>
				<td width="250"> <%=mbean.getId()%>
			</tr>
			
			<tr height="50">
				<td align="center" width="150"> 이메일 </td>
				<td width="250"> <%=mbean.getEmail()%>
			</tr>
			<tr height="50">
				<td align="center" width="150"> 비밀번호 </td>
				<td width="250"> <%=mbean.getPass1()%>
			</tr>
			<tr height="50">
				<td align="center" colspan="2">
				<button onclick="location.href='MemberUpdateForm.jsp?id=<%=mbean.getId()%>'"> 수정 </button>
				<button onclick="location.href='MemberDeleteForm.jsp?id=<%=mbean.getId()%>'"> 삭제 </button>
				<button onclick="location.href='MemberList.jsp'"> 목록 </button>
			</tr>
		
		</table>
	
</body>
</html>