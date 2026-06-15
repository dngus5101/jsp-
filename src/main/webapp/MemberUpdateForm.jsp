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
		String id = request.getParameter("id"); //멤버리스트에서 옴
		MemberDAO mdao = new MemberDAO();
		BoardBean mbean = mdao.oneSelectMember(id); //해당하는 id의 회원정보를
		String savedHobby = mbean.getHobby();
		if(savedHobby == null) savedHobby = "";
		String[] hobbyList = {"독서", "운동", "게임", "영화"};
	
	%>
		<h2>회원 정보 수정하기</h2>
		
		<table width="500" border="1">	
		<form action="MemberUpdateProc.jsp" method="post">
			<tr height="50">
				<td align="center" width="150"> 아이디 </td>
				<td width="250"> <%=mbean.getId()%>
			</tr>
			
			<tr height="50">
				<td align="center" width="150"> 이메일 </td>
				<td width="250"><input type="email" name="email" value="<%=mbean.getEmail()%>"></td>
			</tr>
			<tr height="50">
				<td align="center" width="150"> 성별 </td>
				<td width="250">
					<label><input type="radio" name="gender" value="남" <% if("남".equals(mbean.getGender())) { %>checked<% } %>> 남</label>
					<label><input type="radio" name="gender" value="여" <% if("여".equals(mbean.getGender())) { %>checked<% } %>> 여</label>
				</td>
			</tr>
			<tr height="50">
				<td align="center" width="150"> 취미 </td>
				<td width="250">
				<%
					for(int i=0; i<hobbyList.length; i++) {
				%>
					<label><input type="checkbox" name="hobby" value="<%=hobbyList[i] %>" <% if(savedHobby.indexOf(hobbyList[i]) >= 0) { %>checked<% } %>> <%=hobbyList[i] %></label>
				<%
					}
				%>
				</td>
			</tr>
			<tr height="50">
				<td align="center" width="150"> 기존 비밀번호 </td>
				<td width="250"> <input type="number" name="checkPass">
			</tr>
			<tr height="50">
				<td align="center" width="150"> 새 비밀번호 </td>
				<td width="250"> <input type="number" name="pass1">
			</tr>
			<tr height="50">
				<td align="center" colspan="2">
				<input type = "submit" value="멤버 수정하기">
				<input type = "hidden" name="id" value="<%=mbean.getId()%>">
				<%//아이디를 히든으로 넘김 %>
			</tr>
			</form>
			<tr height="50">
				<td align="center" colspan="2">
					<button onclick="location.href='MemberList.jsp'"> 회원전체보기로 </button>
					<button onclick="location.href='MemberDeleteForm.jsp?id=<%=mbean.getId()%>'"> 삭제합니다 </button>
					<button onclick="location.href='BoardWrite.jsp'"> 회원가입 </button>					
				</td>
				
			</tr>
		</table>
		
	
</body>
</html>
