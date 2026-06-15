<%@page import="model.PostBean"%>
<%@page import="java.util.Vector"%>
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
		PostDAO pdao = new PostDAO();
		Vector<PostBean> vec = pdao.allSelectPost();
		String loginId = (String)session.getAttribute("loginId");
	%>

<div class="container">
	<h2>게시글 목록</h2>
	<a href="index.jsp">메인</a>
	<%
		if(loginId != null) {
	%>
	| <a href="PostWrite.jsp">글쓰기</a>
	<%
		}
	%>
	<br><br>
	<table class="table table-bordered table-striped">
		<tr>
			<th class="text-center" width="80">번호</th>
			<th class="text-center">제목</th>
			<th class="text-center" width="120">작성자</th>
			<th class="text-center" width="120">작성일</th>
		</tr>
		<%
			for(int i=0; i<vec.size(); i++) {
				PostBean bean = vec.get(i);
		%>
		<tr>
			<td class="text-center"><%=bean.getNum() %></td>
			<td><a href="PostInfo.jsp?num=<%=bean.getNum() %>"><%=bean.getTitle() %></a></td>
			<td class="text-center"><%=bean.getWriter() %></td>
			<td class="text-center"><%=bean.getWritedate() %></td>
		</tr>
		<%
			}
		%>
	</table>
</div>

</body>
</html>
