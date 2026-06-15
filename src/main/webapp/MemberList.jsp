<%@page import="model.BoardBean"%>
<%@page import="java.util.Vector"%>
<%@page import="model.MemberDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
</head>
<body>
		
		<!-- 데이터 베이스에서 모든 회훤의 정보를 가져옴. 2.table태그를 이용하여 화면에 회원들의 정보를 출력 -->
		<%request.setCharacterEncoding("UTF-8"); %>
		<%
			MemberDAO mdao = new MemberDAO();
			//회원들의 정보가 얼마나 저장되어있는지 모르기에 가변길이인 Vector를 이용하여 데이터를 저장해줌
			Vector<BoardBean> vec =mdao.allSelectMember();
			
		%>
		
		<div class="container">
			<h2>회원 목록</h2>
			<a href="BoardWrite.jsp">회원가입</a> | <a href="index.jsp">메인</a>
			<br><br>
			<table class="table table-bordered table-striped">
				<tr>
				<th class="text-center">아이디</th>
				<th class="text-center">이메일</th>
				<th class="text-center">성별</th>
				<th class="text-center">취미</th>
				<th class="text-center">수정</th>
				<th class="text-center">삭제</th>
				</tr>
				
				<%
					for(int i = 0; i<vec.size(); i++){
					BoardBean bean = vec.get(i);//벡터에 담긴 빈클래스를 하나씩 추출
				%>		
				<tr>
				<td class="text-center"><a href="MemberInfo.jsp?id=<%=bean.getId()%>"><%=bean.getId() %></a></td>
				<td class="text-center"><%=bean.getEmail() %></td>
				<td class="text-center"><%=bean.getGender() %></td>
				<td class="text-center"><%=bean.getHobby() %></td>
				<td class="text-center"><a href="MemberUpdateForm.jsp?id=<%=bean.getId()%>">수정</a></td>
				<td class="text-center"><a href="MemberDeleteForm.jsp?id=<%=bean.getId()%>">삭제</a></td>
				</tr>
					<%} %>
				
				
			</table>
		</div>
		
		
</body>
</html>
