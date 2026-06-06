<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<!DOCTYPE html>
<html lang="he" dir="rtl">
<head runat="server">
    <meta charset="UTF-8">
    <title>התחברות למערכת</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f3f4f6; margin: 0; padding: 20px;">
    <form id="form1" runat="server">
        
        <nav style="background: #1f2937; padding: 15px; margin-bottom: 20px;">
            <a href="Default.aspx" style="color: white; margin-left: 15px; text-decoration: none;">דף בית</a>
            <a href="About.aspx" style="color: white; margin-left: 15px; text-decoration: none;">אודות</a>
            <a href="Gallery.aspx" style="color: white; margin-left: 15px; text-decoration: none;">גלריה</a>
            <% if (Session["user"] == null) { %>
                <a href="Register.aspx" style="color: white; margin-left: 15px; text-decoration: none;">הרשמה</a>
                <a href="Login.aspx" style="color: #10b981; margin-left: 15px; text-decoration: none; font-weight: bold;">כניסה</a>
            <% } else { %>
                <span style="color: #10b981; margin-left: 15px;">שלום, <%= Session["user"] %></span>
                <a href="Logout.aspx" style="color: #ef4444; text-decoration: none;">התנתק</a>
            <% } %>
        </nav>

        <div style="background: white; max-width: 400px; margin: 50px auto; padding: 30px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
            <h2>התחברות לאתר</h2>
            <p><asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label></p>

            <label>שם משתמש:</label><br />
            <asp:TextBox ID="txtUserName" runat="server" Width="100%"></asp:TextBox><br /><br />

            <label>סיסמה:</label><br />
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Width="100%"></asp:TextBox><br /><br />

            <asp:Button ID="btnLogin" runat="server" Text="התחבר" OnClick="btnLogin_Click" Style="background: #1f2937; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; width: 100%;" />
        </div>
    </form>
</body>
</html>