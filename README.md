# JSP 회원 관리 포트폴리오

JSP와 JDBC를 사용한 간단한 회원 CRUD + 로그인 + 게시글 프로젝트입니다.

## 사용 기술

- Java, JSP
- JDBC (DAO 패턴)
- Oracle Database
- Apache Tomcat 9.0
- Eclipse Dynamic Web Project
- Bootstrap 3

## 주요 기능

- 회원가입 (성별, 취미 포함)
- 회원 목록 / 상세 / 수정 / 삭제
- 로그인 / 로그아웃
- 아이디 저장 (Cookie)
- 게시글 등록 / 목록 / 상세

## 실행 방법

1. Eclipse에서 프로젝트를 Import 합니다.
2. Apache Tomcat 9.0 서버를 연결합니다.
3. Oracle DB 접속 정보를 `MemberDAO.java`, `PostDAO.java`에 맞게 설정합니다.
4. `database.sql`을 실행해 테이블과 샘플 데이터를 만듭니다.
5. Tomcat에 프로젝트를 배포하고 실행합니다.
6. 브라우저에서 `http://localhost:8080/Board/index.jsp` 로 접속합니다.

## 비밀번호 안내

- 비밀번호(pass1)는 **숫자**로 입력합니다.
- 회원가입, 로그인, 수정, 삭제 시 숫자 비밀번호를 사용합니다.

## 로그인 / 아이디 저장

- `LoginForm.jsp`에서 아이디와 숫자 비밀번호로 로그인합니다.
- 로그인 성공 시 session에 `loginId`가 저장됩니다.
- "아이디 저장" 체크 시 Cookie에 아이디가 저장됩니다.
- 체크 해제 시 저장된 아이디 Cookie가 삭제됩니다.
- 다음 접속 시 저장된 아이디가 입력칸에 자동 표시됩니다.

## 게시글 기능

- 로그인한 사용자만 글쓰기가 가능합니다.
- 작성자는 로그인한 아이디가 자동 저장됩니다.
- 게시글 등록, 목록, 상세 조회만 제공합니다.

## DB 테이블 생성

Oracle SQL Developer 또는 sqlplus에서 `database.sql` 파일을 실행합니다.

- `member123` : 회원 테이블 (id, pass1, email, gender, hobby)
- `post123` : 게시글 테이블 (num, title, content, writer, writedate)

## 페이지 구성

| 페이지 | 설명 |
|--------|------|
| index.jsp | 메인 화면 |
| BoardWrite.jsp | 회원가입 |
| LoginForm.jsp | 로그인 |
| Logout.jsp | 로그아웃 |
| MemberList.jsp | 회원 목록 |
| MemberInfo.jsp | 회원 상세 |
| MemberUpdateForm.jsp | 회원 수정 |
| MemberDeleteForm.jsp | 회원 삭제 |
| PostList.jsp | 게시글 목록 |
| PostWrite.jsp | 게시글 작성 |
| PostInfo.jsp | 게시글 상세 |
