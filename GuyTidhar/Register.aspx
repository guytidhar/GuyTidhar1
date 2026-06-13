<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="Register" %>

<!DOCTYPE html>
<html lang="he" dir="rtl">
<head>
    <meta charset="UTF-8">
    <title>ריאל מדריד - הרשמה</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f7f6; margin: 0; padding: 0; color: #333; }
        .navbar { background-color: #112E51; padding: 15px; text-align: center; }
        .navbar a { color: white; text-decoration: none; margin: 0 15px; font-size: 18px; font-weight: bold; }
        .navbar a:hover { color: #FEBE10; }
        .form-container { max-width: 500px; margin: 40px auto; padding: 30px; background: white; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
        h2 { color: #112E51; text-align: center; margin-bottom: 20px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; color: #112E51; }
        .form-group input[type="text"], .form-group input[type="password"], .form-group select, .form-group textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        .radio-group { margin: 10px 0; }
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
        <a href="Register.aspx" style="color: #FEBE10;">הרשמה</a>
        <a href="Login.aspx">התחברות</a>
    </div>

    <div class="form-container">
        <h2>יצירת חשבון חדש</h2>
        <form id="form1" runat="server">
            <div class="form-group">
                <label>שם משתמש:</label>
                <asp:TextBox ID="txtUserName" runat="server"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>אימייל:</label>
                <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>סיסמה:</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>שם פרטי:</label>
                <asp:TextBox ID="txtFirst" runat="server"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>שם משפחה:</label>
                <asp:TextBox ID="txtLast" runat="server"></asp:TextBox>
            </div>
            <div class="radio-group">
                <label><b>מין:</b></label>
                <asp:RadioButton ID="rbMale" runat="server" GroupName="Gender" Text="זכר" Checked="true" />
                <asp:RadioButton ID="rbFemale" runat="server" GroupName="Gender" Text="נקבה" />
            </div>
            <div class="form-group">
                <label>קבוצה אהודה נוספת משלימה:</label>
                <asp:DropDownList ID="ddlTeam" runat="server">
                    <asp:ListItem>אין (רק ריאל מדריד!)</asp:ListItem>
                    <asp:ListItem>מילאן</asp:ListItem>
                    <asp:ListItem>מנצ'סטר יונייטד</asp:ListItem>
                    <asp:ListItem>באיירן מינכן</asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="form-group">
                <label>קצת עליך:</label>
                <asp:TextBox ID="txtAbout" runat="server" TextMode="MultiLine" Rows="3"></asp:TextBox>
            </div>
            <asp:Button ID="btnRegister" runat="server" Text="הירשם עכשיו" OnClick="btnRegister_Click" CssClass="btn-submit" />
            <asp:Label ID="lblMsg" runat="server" CssClass="error-msg"></asp:Label>
        </form>
    </div>

</body>
</html>