package resources.utils;

import java.sql.*;

public class DbUtils {
    public static String getUserName(String username) throws Exception {
        Connection conexion =DriverManager.getConnection("jdbc:h2:mem:testdb","sa","");
        Statement statement = conexion.createStatement();
        ResultSet resultSet = statement.executeQuery("SELECT '"+username+"' AS name");
        resultSet.next();
        return resultSet.getString("name");
    }

}
