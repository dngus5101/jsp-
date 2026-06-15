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

<div class="container">
	<h2>회원가입</h2>
     <form action="MemberJoinProc.jsp" method="post" class="form-horizontal">
     	<table class="table">
     		<tr height="50">
     			<td width="150" align="center"> 아이디 </td>
     			<td width="350"> <input type="text" name="id" class="form-control"></td>
     		</tr>
     		<tr height="50">
     			<td width="150" align="center"> 패스워드 </td>
     			<td width="350"> <input type="number" name="pass1" class="form-control"></td>
     		</tr>
     		<tr height="50">
     			<td width="150" align="center"> 이메일 </td>
     			<td width="350"> <input type="text" name="email" class="form-control"></td>
     		</tr>
     		<tr height="50">
     			<td width="150" align="center"> 성별 </td>
     			<td width="350">
     				<label><input type="radio" name="gender" value="남"> 남</label>
     				<label><input type="radio" name="gender" value="여"> 여</label>
     			</td>
     		</tr>
     		<tr height="50">
     			<td width="150" align="center"> 취미 </td>
     			<td width="350">
     			<%
     				String[] hobbyList = {"독서", "운동", "게임", "영화"};
     				for(int i=0; i<hobbyList.length; i++) {
     			%>
     				<label><input type="checkbox" name="hobby" value="<%=hobbyList[i] %>"> <%=hobbyList[i] %></label>
     			<%
     				}
     			%>
     			</td>
     		</tr>
     	</table>
     	<input type="submit" value="가입하기" class="btn btn-primary">
     	<button type="button" onclick="location.href='MemberList.jsp'" class="btn btn-default">목록</button>
     	<button type="button" onclick="location.href='index.jsp'" class="btn btn-default">메인</button>
     </form>
</div>
</body>
</html>
