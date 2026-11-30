import java.sql.*;

public class ConexaoDB {
    
    private static Connection con;
    private static Statement  state;
    
    //private static String url  = "jdbc:postgresql://bd.utfpr.edu.br:8080/bd";    
    private static String URL  = "jdbc:postgresql://localhost:5432/bd";
    private static final String USER = "usuario";                
    private static final String PASS = "senha";        
    
    private static Connection getConexao() throws Exception {

        if (con == null || con.isClosed()) {

            DriverManager.registerDriver(new org.postgresql.Driver()); 
            Class.forName("org.postgresql.Driver");

            con = null;
            con = DriverManager.getConnection(URL, USER, PASS);
            con.setAutoCommit(false);
        }

        return con;
    }
    
    private static Statement getStatement() throws Exception {

        con = getConexao();
        state = con.createStatement();

        return state;
    }
    
    private static void closeStatement() throws Exception {

        if (state != null) {
            state.close();
            state = null;
        }
    }   
    
    public static void commit() throws Exception {
        con = getConexao();
        con.commit();        
    }
    
    public static void rollback() throws Exception {
        con = getConexao();
        con.rollback();
    }
    
    public static void closeAll() throws Exception {

        closeStatement();

        if (con != null) {
            con.close();
            con = null;
        }
    }
    
    public static ResultSet executaConsulta(String sql) throws Exception {

        state = getStatement();

        return state.executeQuery(sql);
    }
    
    public static int executaAlteracao(String sql) throws Exception {
        
        state = getStatement();
       
        return state.executeUpdate(sql);
    }
    
    public static String getDataHora() throws Exception {

        ResultSet dados = executaConsulta("SELECT CURRENT_TIMESTAMP");
        
        if (dados.next()) {
            return dados.getString(1);
        } else {
            throw new RuntimeException("Não foi possível recuperar a Data e Hora atual do Banco de Dados!");
        }
    }
}