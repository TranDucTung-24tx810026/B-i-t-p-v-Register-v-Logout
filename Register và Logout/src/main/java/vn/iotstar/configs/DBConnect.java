package vn.iotstar.configs;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

public class DBConnect {
	 private final String serverName = "DESKTOP-2F6BH1O\\DATA";
	 private final String dbName = "LTWEBTUXA";
	 private final String portNumber = "1433";
	 private final String instance = "";
	 private final String userID = "sa";
	 private final String password = "123";
	 
	 public Connection getConnection() throws Exception {
		 String url = "jdbc:sqlserver://" + serverName + ":" + 
		portNumber + "\\" + instance + ";encrypt=true; trustServerCertificate=true; databaseName=" + dbName;
		 if (instance == null || instance.trim().isEmpty())
		 url = "jdbc:sqlserver://"+serverName+":"+portNumber
		 +";encrypt=true; trustServerCertificate=true; databaseName="+dbName;
		 Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
		 return DriverManager.getConnection(url, userID, password);
		 }
	 
	 public Connection getConnectionW() throws Exception {
		 String url = "jdbc:sqlserver://" + serverName + ":" + portNumber
		 + "\\" + instance + ";encrypt=true; trustServerCertificate=true; integratedSecurity=true;databaseName=" + 
		dbName;
		 if (instance == null || instance.trim().isEmpty())
		 url = "jdbc:sqlserver://" + serverName + ":" + portNumber + 
		";encrypt=true; trustServerCertificate=true; integratedSecurity=true;databaseName=" + dbName;
		 //DriverManager.registerDriver(new com.microsoft.sqlserver.jdbc.SQLServerDriver());
		 Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
		 return DriverManager.getConnection(url);
		 }
	 
			public static void main(String[] args) {
				try {

					Connection conn = new DBConnect().getConnection();

					PreparedStatement stmt = conn.prepareStatement("INSERT INTO SinhVien(id, name, address) "

							+ "VALUES (?, ?, ?)");

					stmt.setInt(1, 3);
					stmt.setString(2, "Duy");
					stmt.setString(3, "HCM");

					stmt.execute();
					stmt = conn.prepareStatement("SELECT * FROM SinhVien");
					ResultSet rs = stmt.executeQuery();
					// show data
					while (rs.next()) {
						System.out
								.println(rs.getInt("id") + " " + rs.getString("name") + " " + rs.getString("address"));
					}
					conn.close();

				} catch (Exception e) {
					e.printStackTrace();
				}
			}
		}
