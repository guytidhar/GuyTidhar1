<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<!DOCTYPE html>
<html lang="he" dir="rtl">
<head>
    <meta charset="UTF-8">
    <title>ריאל מדריד - התחברות</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f7f6; margin: 0; padding: 0; color: #333; }
        .navbar { background-color: #112E51; padding: 15px; text-align: center; }
        .navbar a { color: white; text-decoration: none; margin: 0 15px; font-size: 18px; font-weight: bold; }
        .navbar a:hover { color: #FEBE10; }
        .form-container { max-width: 400px; margin: 80px auto; padding: 30px; background: white; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
        h2 { color: #112E51; text-align: center; margin-bottom: 20px; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; color: #112E51; }
        .form-group input[type="text"], .form-group input[type="password"] { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        .btn-submit { width: 100%; background-color: #112E51; color: white; border: none; padding: 12px; font-size: 16px; font-weight: bold; border-radius: 4px; cursor: pointer; }
        .btn-submit:hover { background-color: #1d4b80; }
        .error-msg { color: red; text-align: center; margin-top: 10px; display: block; }
    </style>
</head>
<body>

    <div class="navbar">
        <a href="Default.aspx">דף הבית</a>
        <a href="About.aspx">אודות</a>
        <a href="Gallery.aspx">גלריה היסטורית</a>
        <a href="Register.aspx">הרשמה</a>
        <a href="Login.aspx" style="color: #FEBE10;">התחברות</a>
    </div>

    <div class="form-container">
        <h2>כניסת משתמשים</h2>
        <form id="form1" runat="server">
            <div class="form-group">
                <label>שם משתמש:</label>
                <asp:TextBox ID="txtUserName" runat="server"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>סיסמה:</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
            </div>
            <asp:Button ID="btnLogin" runat="server" Text="התחבר" OnClick="btnLogin_Click" CssClass="btn-submit" />
            <asp:Label ID="lblMsg" runat="server" CssClass="error-msg"></asp:Label>
        </form>
    </div>

</body>
</html>