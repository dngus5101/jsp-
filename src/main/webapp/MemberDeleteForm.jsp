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

	<%
		String id = request.getParameter("id");
		MemberDAO mdao = new MemberDAO();
		BoardBean mbean = mdao.oneSelectMember(id);
	%>

	<h2>회원 삭제</h2>
	<table width="500" border="1">
	<form action="MemberDeleteProc.jsp" method="post">
		<tr height="50">
			<td align="center" width="150">아이디</td>
			<td width="250"><%=mbean.getId()%></td>
		</tr>
		<tr height="50">
			<td align="center" width="150">비밀번호</td>
			<td width="250"><input type="password" name="pass1"></td>
		</tr>
		<tr height="50">
			<td align="center" colspan="2">
				<input type="submit" value="삭제하기">
				<input type="hidden" name="id" value="<%=mbean.getId()%>">
			</td>
		</tr>
	</form>
		<tr height="50">
			<td align="center" colspan="2">
				<button onclick="location.href='MemberList.jsp'">목록으로</button>
			</td>
		</tr>
	</table>

</body>
</html>
