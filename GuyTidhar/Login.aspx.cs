using System;
using System.Data.SqlClient;

public partial class Login : System.Web.UI.Page
{
    string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\Database.mdf;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "SELECT COUNT(*) FROM Users WHERE UserName = @User AND Password = @Pass";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@User", txtUserName.Text);
            cmd.Parameters.AddWithValue("@Pass", txtPassword.Text);

            conn.Open();
            int userExists = (int)cmd.ExecuteScalar();

            if (userExists > 0)
            {
                //להגנה: Session הוא משתנה גלובלי של השרת ששומר את שם המשתמש בזיכרון, וכך האתר יודע שהמשתמש מחובר גם כשהוא עובר לדפים אחרים
                Session["user"] = txtUserName.Text;
                Response.Redirect("Default.aspx");
            }
            else
            {
                lblMsg.Text = "שם משתמש או סיסמה שגויים!";
            }
        }
    }
}