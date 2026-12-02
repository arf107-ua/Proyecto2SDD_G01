import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.sql.*;

/** Initialize the bundled demo only when the persistent database is empty. */
public class InitDatabase {
    public static void main(String[] args) throws Exception {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection db = null;
        for (int i = 0; i < 60; i++) {
            try {
                db = DriverManager.getConnection("jdbc:derby://localhost:50124/BookStoreDB;create=true", "manager", "manager");
                break;
            } catch (SQLException e) {
                if (i == 59) throw e;
                Thread.sleep(1000);
            }
        }
        try (Connection connection = db) {
            try (ResultSet tables = connection.getMetaData().getTables(null, "APP", "USER", new String[]{"TABLE"})) {
                if (tables.next()) {
                    System.out.println("Using existing BookStoreDB");
                    return;
                }
            }
            connection.setAutoCommit(false);
            try {
                for (String file : new String[]{"structure.sql", "data.sql"}) {
                    String sql = new String(Files.readAllBytes(Paths.get(args[0], file)), StandardCharsets.UTF_8);
                    sql = sql.replaceAll("(?m)^\\s*--[^\\r\\n]*", "");
                    StringBuilder statement = new StringBuilder();
                    boolean quoted = false;
                    for (int i = 0; i < sql.length(); i++) {
                        char c = sql.charAt(i);
                        if (c == '\'') {
                            if (quoted && i + 1 < sql.length() && sql.charAt(i + 1) == '\'') {
                                statement.append(c).append(sql.charAt(++i));
                                continue;
                            }
                            quoted = !quoted;
                        }
                        if (c == ';' && !quoted) {
                            execute(connection, statement.toString());
                            statement.setLength(0);
                        } else statement.append(c);
                    }
                    execute(connection, statement.toString());
                }
                connection.commit();
                System.out.println("BookStoreDB initialized with bundled demo data");
            } catch (Exception e) {
                connection.rollback();
                throw e;
            }
        }
    }
    private static void execute(Connection db, String sql) throws SQLException {
        if (!sql.trim().isEmpty()) try (Statement statement = db.createStatement()) {
            statement.execute(sql);
        }
    }
}
