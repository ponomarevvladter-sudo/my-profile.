using System.Security.Cryptography;
using System.Text;
using System.Windows;
using Microsoft.Data.SqlClient;
namespace FilmotekaApp;
public partial class LoginWindow : Window
{
    private const string Cs = "Server=localhost;Database=FilmotekaDB;Trusted_Connection=True;TrustServerCertificate=True;";
    public LoginWindow(){InitializeComponent();}
    private static string Hash(string value)=>Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(value)));
    private void Login_Click(object sender,RoutedEventArgs e)
    {
        try {
            using var cn=new SqlConnection(Cs); cn.Open();
            using var cmd=new SqlCommand("SELECT COUNT(*) FROM dbo.AppUser WHERE Login=@l AND PasswordHash=@p",cn);
            cmd.Parameters.AddWithValue("@l",LoginBox.Text.Trim()); cmd.Parameters.AddWithValue("@p",Hash(PasswordBox.Password));
            if(Convert.ToInt32(cmd.ExecuteScalar())==1){new MainWindow().Show(); Close();}
            else MessageText.Text="Неверный логин или пароль.";
        } catch(Exception ex){MessageText.Text="Ошибка подключения: "+ex.Message;}
    }
    private void Register_Click(object sender,RoutedEventArgs e)
    {
        if(string.IsNullOrWhiteSpace(LoginBox.Text)||PasswordBox.Password.Length<6){MessageText.Text="Введите логин и пароль не короче 6 символов.";return;}
        try{
            using var cn=new SqlConnection(Cs); cn.Open();
            using var cmd=new SqlCommand("INSERT dbo.AppUser(Login,PasswordHash,DisplayName) VALUES(@l,@p,@d)",cn);
            cmd.Parameters.AddWithValue("@l",LoginBox.Text.Trim());cmd.Parameters.AddWithValue("@p",Hash(PasswordBox.Password));cmd.Parameters.AddWithValue("@d",LoginBox.Text.Trim());
            cmd.ExecuteNonQuery(); MessageText.Text="Регистрация успешна. Теперь войдите.";
        }catch(SqlException ex) when(ex.Number==2627||ex.Number==2601){MessageText.Text="Такой логин уже существует.";}
        catch(Exception ex){MessageText.Text="Ошибка регистрации: "+ex.Message;}
    }
}
