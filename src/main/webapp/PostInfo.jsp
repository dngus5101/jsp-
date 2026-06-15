<%@page import="model.PostBean"%>
<%@page import="model.PostDAO"%>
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

	<%
		int num = Integer.parseInt(request.getParameter("num"));
		PostDAO pdao = new PostDAO();
		PostBean pbean = pdao.oneSelectPost(num);
	%>

<div class="container">
	<h2>게시글 상세</h2>
	<table class="table table-bordered">
		<tr>
			<td width="150" align="center">번호</td>
			<td><%=pbean.getNum() %></td>
		</tr>
		<tr>
			<td align="center">제목</td>
			<td><%=pbean.getTitle() %></td>
		</tr>
		<tr>
			<td align="center">작성자</td>
			<td><%=pbean.getWriter() %></td>
		</tr>
		<tr>
			<td align="center">작성일</td>
			<td><%=pbean.getWritedate() %></td>
		</tr>
		<tr>
			<td align="center">내용</td>
			<td><%=pbean.getContent() %></td>
		</tr>
	</table>
	<button onclick="location.href='PostList.jsp'" class="btn btn-default">목록</button>
	<button onclick="location.href='index.jsp'" class="btn btn-default">메인</button>
</div>

</body>
</html>
