package model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Vector;

public class PostDAO {
	String id = "system";
	String pass = "9119";
	String url = "jdbc:oracle:thin:@39.116.171.144:1521:XE";

	Connection con;
	PreparedStatement pstmt;
	ResultSet rs;

	public void getCon() {
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
			con = DriverManager.getConnection(url, id, pass);
		} catch (Exception e) {

		}
	}

	public void insertPost(PostBean pbean) {
		try {
			getCon();
			String sql = "select nvl(max(num),0)+1 from post123";
			pstmt = con.prepareStatement(sql);
			rs = pstmt.executeQuery();
			int num = 1;
			if (rs.next()) {
				num = rs.getInt(1);
			}
			rs.close();
			pstmt.close();

			sql = "insert into post123 values(?,?,?,?,sysdate)";
			pstmt = con.prepareStatement(sql);
			pstmt.setInt(1, num);
			pstmt.setString(2, pbean.getTitle());
			pstmt.setString(3, pbean.getContent());
			pstmt.setString(4, pbean.getWriter());
			pstmt.executeUpdate();
			con.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public Vector<PostBean> allSelectPost() {
		Vector<PostBean> v = new Vector<>();
		try {
			getCon();
			String sql = "select num, title, content, writer, to_char(writedate,'YYYY-MM-DD') from post123 order by num desc";
			pstmt = con.prepareStatement(sql);
			rs = pstmt.executeQuery();
			while (rs.next()) {
				PostBean bean = new PostBean();
				bean.setNum(rs.getInt(1));
				bean.setTitle(rs.getString(2));
				bean.setContent(rs.getString(3));
				bean.setWriter(rs.getString(4));
				bean.setWritedate(rs.getString(5));
				v.add(bean);
			}
			con.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return v;
	}

	public PostBean oneSelectPost(int num) {
		PostBean bean = new PostBean();
		try {
			getCon();
			String sql = "select num, title, content, writer, to_char(writedate,'YYYY-MM-DD') from post123 where num=?";
			pstmt = con.prepareStatement(sql);
			pstmt.setInt(1, num);
			rs = pstmt.executeQuery();
			if (rs.next()) {
				bean.setNum(rs.getInt(1));
				bean.setTitle(rs.getString(2));
				bean.setContent(rs.getString(3));
				bean.setWriter(rs.getString(4));
				bean.setWritedate(rs.getString(5));
			}
			con.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return bean;
	}

}
