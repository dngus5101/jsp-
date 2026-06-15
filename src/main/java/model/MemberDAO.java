package model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Vector;

//오라클 데이터 베이스에 연결하고 select, insert, delete 작업을 실행해주는 클래스입니다.
public class MemberDAO {
	String id = "system";
	String pass = "9119";
	String url = "jdbc:oracle:thin:@39.116.171.144:1521:XE";
	
	Connection con; //데이터베이스에 접근할수 있도록 설정
	PreparedStatement pstmt;//데이터 베이스에서 
	ResultSet rs; //데이터 베이스의 테이블의 결과
	
	
	
	
	//데이터 베이스에 접근할수 있도록 도와주는 메소도
	public void getCon() {
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver"); // JAVA <===> ORACLE 
			//해당 데이터 베이스에 접속
			con = DriverManager.getConnection(url, id, pass);
		}catch(Exception e) {
			
		}
	}
	
	
	//데이터 베이스에 한사람의 회원 정보를 저장해주는 메소드
	public void insertMember(BoardBean mbean) {
		try {
			getCon();
			 // Class = Type , Instance, 
			String sql = "insert into member123 values(?,?,?,?,?)";
			//쿼리를 사용하도록 설정
			PreparedStatement pstmt = con.prepareStatement(sql);
			//?에 맞게 데이터를 맵핑
			pstmt.setString(1, mbean.getId());
			pstmt.setInt(2, mbean.getPass1());
			pstmt.setString(3, mbean.getEmail());
			pstmt.setString(4, mbean.getGender());
			pstmt.setString(5, mbean.getHobby());
			
			//4. 오라클에서 쿼리를 실행하시오
			pstmt.executeUpdate();//insert, update, delete 시 사용

			//자원반납
			con.close();

		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	
	//모든회원의 정보를 리턴해주는 
	public Vector<BoardBean> allSelectMember(){
		//가변길이로 데이터를 저장
		Vector<BoardBean> v = new Vector<>();
		//데이터 베이스는 무조건 
		try {
			//커넥션 반복된다
			getCon();
			//쿼리 준비
			String sql = "select * from member123";
			//쿼리를 실행시켜주는 객체 선언
			pstmt = con.prepareStatement(sql);
			//결과를 쿼리를 실행시킨 결과를 리턴해서 받아줌(오라클 테이블의 내용검색된 결과를 자바 객체에 저장)
			rs = pstmt.executeQuery();
			//반복문을 사용해서 rs에 저장된 데이터를 추출해놔야함
			while(rs.next()) {//저장된 데이터 만큼까지 반복문을 돌리겠다라는 뜻입니다.
				BoardBean bean = new BoardBean(); // 컬럼으로 나뉘어진 데이터를 빈클래스에 저장하기 위해서
				bean.setId(rs.getString(1));
				bean.setPass1(rs.getInt(2));
				bean.setEmail(rs.getString(3));
				bean.setGender(rs.getString(4));
				bean.setHobby(rs.getString(5));
				//패키징된 빈을 벡터에
				v.add(bean); //0번지부터 순서데로 데이터 저장 
			}
			//자원 반납
			con.close();
			
			
		}catch(Exception e) {
			//TOOD:
		}
		//다저장된 벡터를 리턴	
		
		return v;
	}
	
	
	//한살마의 정보를 리턴하는 메소드 작성
	public BoardBean oneSelectMember(String id) {
		//한사람에 대한 정보만 리턴하기에 빈클래스 객체 생성
		BoardBean bean = new BoardBean();
		
		try {
			getCon();
			//쿼리준비
			String sql="select * from member123 where id=?";
			pstmt = con.prepareStatement(sql);
			pstmt.setString(1, id);
			//쿼리 실행 
			rs = pstmt.executeQuery();
			if(rs.next()) {
				bean.setId(rs.getString(1));
				bean.setPass1(rs.getInt(2));
				bean.setEmail(rs.getString(3));
				bean.setGender(rs.getString(4));
				bean.setHobby(rs.getString(5));
			}
			//자원반납
			con.close();
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		//리턴
		return bean;
		
		
	}
	
	
	//한회원의 패스워드값을 리턴하는 메소드를 작성
	public int getPass(String id) {
		int pass = 0;
		try {
			getCon();
			String sql = "select pass1 from member123 where id=?";
			pstmt = con.prepareStatement(sql);
			pstmt.setString(1, id);
			rs = pstmt.executeQuery();
			if(rs.next()) {
				pass = rs.getInt(1);
			}
			con.close();
		}catch(Exception e) {
			e.printStackTrace();
		}
		return pass;
	}
	
	//회원 삭제 
	//delete from member where id=?
	//pstmt.setString(1, id);
	public void deleteMember(String id) {
		try {
			getCon();
			String sql = "delete from member123 where id=?";
			pstmt = con.prepareStatement(sql);
			pstmt.setString(1, id);
			pstmt.executeUpdate();
			con.close();
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
	
	//한명의 회원의 정보를 수정하는 메소도 
	//업데이트멤버로 빈으로 데이터 받음
	//쿼리 - update meeber set email=?, tel=? where id=?
	public void updateMember(BoardBean mbean) {
		try {
			getCon();
			String sql = "update member123 set pass1=?, email=?, gender=?, hobby=? where id=?";
			pstmt = con.prepareStatement(sql);
			pstmt.setInt(1, mbean.getPass1());
			pstmt.setString(2, mbean.getEmail());
			pstmt.setString(3, mbean.getGender());
			pstmt.setString(4, mbean.getHobby());
			pstmt.setString(5, mbean.getId());
			pstmt.executeUpdate();
			con.close();
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
	
	
	//케넥션 풀 사용
	//외부 데이터 읽어들이는 코드
	//Context initctx = new initialContext();
	//톰캣 서버에 정보를 담아놓은곳으로 이동
	//Context envctx = (Context) initctx.lookup("java:comp/env");
	//데이터 소스 객체를 선언
	//DataSource ds = (datasource0 envctx.lookup('jdbc/pool");
	//데이터 소스 기준으로 커넥션을 연결
	//con = ds.getconnction();
	
	//server.xml 에 jdbc/pool 로 데이터풀 설정해두었습니다 
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
}
