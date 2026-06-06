<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="Register" %>

<!DOCTYPE html>
<html lang="he" dir="rtl">
<head runat="server">
    <meta charset="UTF-8">
    <title>הרשמה למערכת</title>
    
    <script>
        function validateForm() {
            var username = document.getElementById('<%= txtUserName.ClientID %>').value;
            var email = document.getElementById('<%= txtEmail.ClientID %>').value;
            var pass = document.getElementById('<%= txtPassword.ClientID %>').value;
            var agree = document.getElementById('<%= chkAgree.ClientID %>').checked;

            if (username.length < 3) {
                alert("שם משתמש חייב להיות לפחות 3 תווים!");
                return false;
            }
            if (email.indexOf('@') === -1) {
                alert("כתובת אימייל לא תקינה!");
                return false;
            }
            if (pass.length < 4) {
                alert("הסיסמה קצרה מדי!");
                return false;
            }
            if (!agree) {
                alert("עליך לאשר את תנאי השימוש!");
                return false;
            }
            return true;
        }
    </script>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f3f4f6; margin: 0; padding: 20px;">
    <form id="form1" runat="server">
        
        <nav style="background: #1f2937; padding: 15px; margin-bottom: 20px;">
            <a href="Default.aspx" style="color: white; margin-left: 15px; text-decoration: none;">דף בית</a>
            <a href="About.aspx" style="color: white; margin-left: 15px; text-decoration: none;">אודות</a>
            <a href="Gallery.aspx" style="color: white; margin-left: 15px; text-decoration: none;">גלריה</a>
            <a href="Register.aspx" style="color: #10b981; margin-left: 15px; text-decoration: none; font-weight: bold;">הרשמה</a>
            <a href="Login.aspx" style="color: white; margin-left: 15px; text-decoration: none;">כניסה</a>
        </nav>

        <div style="background: white; max-width: 500px; margin: 0 auto; padding: 30px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
            <h2>הרשמה למרכז הכדורגל</h2>
            <p><asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label></p>
            
            <label>שם משתמש (ייחודי):</label><br />
            <asp:TextBox ID="txtUserName" runat="server" Width="100%"></asp:TextBox><br /><br />

            <label>אימייל:</label><br />
            <asp:TextBox ID="txtEmail" runat="server" Width="100%"></asp:TextBox><br /><br />

            <label>סיסמה:</label><br />
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Width="100%"></asp:TextBox><br /><br />

            <label>שם פרטי:</label><br />
            <asp:TextBox ID="txtFirst" runat="server" Width="100%"></asp:TextBox><br /><br />

            <label>שם משפחה:</label><br />
            <asp:TextBox ID="txtLast" runat="server" Width="100%"></asp:TextBox><br /><br />

            <label>מין:</label><br />
            <asp:RadioButton ID="rbMale" runat="server" GroupName="Gender" Text="זכר" Checked="true" />
            <asp:RadioButton ID="rbFemale" runat="server" GroupName="Gender" Text="נקבה" /><br /><br />

            <label>קבוצה אהודה:</label><br />
            <asp:DropDownList ID="ddlTeam" runat="server">
                <asp:ListItem Text="מכבי תל אביב" Value="MTA"></asp:ListItem>
                <asp:ListItem Text="מכבי חיפה" Value="MH"></asp:ListItem>
                <asp:ListItem Text="ריאל מדריד" Value="RM"></asp:ListItem>
            </asp:DropDownList><br /><br />

            <label>קצת עליך:</label><br />
            <asp:TextBox ID="txtAbout" runat="server" TextMode="MultiLine" Rows="4" Style="width:100%;"></asp:TextBox><br /><br />

            <asp:CheckBox ID="chkAgree" runat="server" Text="אני מאשר את תנאי האתר" /><br /><br />

            <asp:Button ID="btnRegister" runat="server" Text="הירשם עכשיו" OnClientClick="return validateForm();" OnClick="btnRegister_Click" Style="background: #10b981; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer;" />
        </div>
    </form>
</body>
</html>