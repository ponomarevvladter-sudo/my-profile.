using System.Data;
using System.Windows;
using System.Windows.Controls;
using Microsoft.Data.SqlClient;
namespace FilmotekaApp;
public partial class MainWindow : Window
{
    private const string Cs = "Server=localhost;Database=FilmotekaDB;Trusted_Connection=True;TrustServerCertificate=True;";
    public MainWindow(){InitializeComponent();Loaded+=(s,e)=>LoadData();}
    private string Query()=>TableBox.SelectedIndex switch {
        1=>"SELECT CustomerID,LastName,FirstName,Phone,Email,RegistrationDate FROM dbo.Customer ORDER BY LastName",
        2=>"SELECT LibrarianID,LastName,FirstName,MiddleName,Phone,HireDate,IsActive FROM dbo.Librarian ORDER BY LastName",
        3=>"SELECT i.IssueID,f.Title,c.LastName+' '+c.FirstName AS Customer,l.LastName+' '+l.FirstName AS Librarian,i.IssueDate,i.DueDate,i.ReturnDate FROM dbo.FilmIssue i JOIN dbo.Film f ON f.FilmID=i.FilmID JOIN dbo.Customer c ON c.CustomerID=i.CustomerID JOIN dbo.Librarian l ON l.LibrarianID=i.LibrarianID ORDER BY i.IssueDate DESC",
        _=>"SELECT FilmID,Title,Director,ReleaseYear,Genre,DurationMinutes,AgeRating,IsAvailable FROM dbo.Film ORDER BY Title"
    };
    private void LoadData(){
        try{using var cn=new SqlConnection(Cs);using var da=new SqlDataAdapter(Query(),cn);var dt=new DataTable();da.Fill(dt);DataGridView.ItemsSource=dt.DefaultView;StatusText.Text=$"Записей: {dt.Rows.Count}";}
        catch(Exception ex){StatusText.Text="Ошибка: "+ex.Message;}
    }
    private void Refresh_Click(object sender,RoutedEventArgs e)=>LoadData();
    private void TableBox_SelectionChanged(object sender,SelectionChangedEventArgs e){if(IsLoaded)LoadData();}
}
