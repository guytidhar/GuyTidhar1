<%@ Page Language="C#" AutoEventWireup="true" CodeFile="About.aspx.cs" Inherits="About" %>

<!DOCTYPE html>
<html lang="he" dir="rtl">
<head runat="server">
    <meta charset="UTF-8">
    <title>אודות המפתח</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f3f4f6; margin: 0; padding: 20px;">
    <form id="form1" runat="server">
        
        <nav style="background: #1f2937; padding: 15px; margin-bottom: 20px;">
            <a href="Default.aspx" style="color: white; margin-left: 15px; text-decoration: none;">דף בית</a>
            <a href="About.aspx" style="color: #10b981; margin-left: 15px; text-decoration: none; font-weight: bold;">אודות</a>
            <a href="Gallery.aspx" style="color: white; margin-left: 15px; text-decoration: none;">גלריה</a>
            <% if (Session["user"] == null) { %>
                <a href="Register.aspx" style="color: white; margin-left: 15px; text-decoration: none;">הרשמה</a>
                <a href="Login.aspx" style="color: white; margin-left: 15px; text-decoration: none;">כניסה</a>
            <% } else { %>
                <span style="color: #10b981; margin-left: 15px;">שלום, <%= Session["user"] %></span>
                <a href="Logout.aspx" style="color: #ef4444; text-decoration: none;">התנתק</a>
            <% } %>
        </nav>

        <div style="background: white; max-width: 600px; margin: 0 auto; padding: 30px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); text-align: center;">
            <h2>אודות מפתח האתר</h2>
            <br />
            <img src="me.jpg" alt="תמונת מפתח" style="width: 150px; height: 150px; border-radius: 50%; background-color: #ccc; object-fit: cover;" />
            <br /><br />
            <p><strong>שם הסטודנט:</strong> יוסי כהן</p>
            <p><strong>כיתה / מסלול:</strong> פרויקט גמר פיתוח אתרי אינטרנט ASP.NET</p>
            <p>אתר זה נבנה כפרויקט סיום המשלב טכנולוגיות צד לקוח וצד שרת, עבודה מול מסדי נתונים רלציוניים (MDF) וניהול הרשאות משתמשים בעזרת Sessions.</p>
        </div>
    </form>
</body>
</html>