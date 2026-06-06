<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Default" %>

<!DOCTYPE html>
<html lang="he" dir="rtl">
<head runat="server">
    <meta charset="UTF-8">
    <title>דף הבית - מרכז הכדורגל</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f3f4f6; margin: 0; padding: 20px;">
    <form id="form1" runat="server">
        
        <nav style="background: #1f2937; padding: 15px; margin-bottom: 20px;">
            <a href="Default.aspx" style="color: #10b981; margin-left: 15px; text-decoration: none; font-weight: bold;">דף בית</a>
            <a href="About.aspx" style="color: white; margin-left: 15px; text-decoration: none;">אודות</a>
            <a href="Gallery.aspx" style="color: white; margin-left: 15px; text-decoration: none;">גלריה</a>
            <% if (Session["user"] == null) { %>
                <a href="Register.aspx" style="color: white; margin-left: 15px; text-decoration: none;">הרשמה</a>
                <a href="Login.aspx" style="color: white; margin-left: 15px; text-decoration: none;">כניסה</a>
            <% } else { %>
                <span style="color: #10b981; margin-left: 15px;">שלום, <%= Session["user"] %></span>
                <a href="Logout.aspx" style="color: #ef4444; text-decoration: none;">התנתק</a>
            <% } %>
        </nav>

        <div style="background: white; max-width: 800px; margin: 0 auto; padding: 30px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); text-align: center;">
            <h1>ברוכים הבאים למרכז הכדורגל הדינמי</h1>
            <p style="font-size: 18px; color: #4b5563;">האתר המוביל לניהול קבוצות, אוהדים וסטטיסטיקות כדורגל בזמן אמת.</p>
            <hr style="margin: 30px 0; border: 0; border-top: 1px solid #e5e7eb;" />
            <h3>מה תמצאו באתר?</h3>
            <p>מערכת הרשמה מאובטחת, אזור אישי לחברים רשומים, וגלריית תמונות מהמגרשים המובילים בעולם.</p>
        </div>
    </form>
</body>
</html>