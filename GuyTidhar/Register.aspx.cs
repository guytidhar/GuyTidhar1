using System;
using System.Data.SqlClient;

public partial class Register : System.Web.UI.Page
{
    //  להגנה: connStr הוא מחרוזת החיבור שמסבירה לתוכנה איפה נמצא קובץ ה-Database.mdf
    string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\Database.mdf;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            // שליף להגנה: כאן אני מריץ שאילתת SELECT שסופרת כמה משתמשים יש עם השם הזה. אם המספר גדול מ-0, אני עוצר את ההרשמה ומציג שגיאה
            string checkQuery = "SELECT COUNT(*) FROM Users WHERE UserName = @User";
            SqlCommand checkCmd = new SqlCommand(checkQuery, conn);
            checkCmd.Parameters.AddWithValue("@User", txtUserName.Text);

            conn.Open();
            int userExists = (int)checkCmd.ExecuteScalar();

            if (userExists > 0)
            {
                lblMsg.Text = "שם המשתמש כבר תפוס במערכת!";
                return;
            }

            string insertQuery = "INSERT INTO Users (UserName, Email, Password, FirstName, LastName, Gender, Country, About) " +
                                 "VALUES (@User, @Email, @Pass, @First, @Last, @Gender, @Country, @About)";

            SqlCommand insertCmd = new SqlCommand(insertQuery, conn);
            insertCmd.Parameters.AddWithValue("@User", txtUserName.Text);
            insertCmd.Parameters.AddWithValue("@Email", txtEmail.Text);
            insertCmd.Parameters.AddWithValue("@Pass", txtPassword.Text);
            insertCmd.Parameters.AddWithValue("@First", txtFirst.Text);
            insertCmd.Parameters.AddWithValue("@Last", txtLast.Text);
            insertCmd.Parameters.AddWithValue("@Gender", rbMale.Checked ? "זכר" : "נקבה");
            insertCmd.Parameters.AddWithValue("@Country", ddlTeam.SelectedItem.Text);
            insertCmd.Parameters.AddWithValue("@About", txtAbout.Text);

            insertCmd.ExecuteNonQuery();

            Response.Redirect("Login.aspx");
        }
    }
}