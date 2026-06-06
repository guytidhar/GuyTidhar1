<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Gallery.aspx.cs" Inherits="Gallery" %>

<!DOCTYPE html>
<html lang="he" dir="rtl">
<head runat="server">
    <meta charset="UTF-8">
    <title>גלריית תמונות</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f3f4f6; margin: 0; padding: 20px;">
    <form id="form1" runat="server">
        
        <nav style="background: #1f2937; padding: 15px; margin-bottom: 20px;">
            <a href="Default.aspx" style="color: white; margin-left: 15px; text-decoration: none;">דף בית</a>
            <a href="About.aspx" style="color: white; margin-left: 15px; text-decoration: none;">אודות</a>
            <a href="Gallery.aspx" style="color: #10b981; margin-left: 15px; text-decoration: none; font-weight: bold;">גלריה</a>
            <% if (Session["user"] == null) { %>
                <a href="Register.aspx" style="color: white; margin-left: 15px; text-decoration: none;">הרשמה</a>
                <a href="Login.aspx" style="color: white; margin-left: 15px; text-decoration: none;">כניסה</a>
            <% } else { %>
                <span style="color: #10b981; margin-left: 15px;">שלום, <%= Session["user"] %></span>
                <a href="Logout.aspx" style="color: #ef4444; text-decoration: none;">התנתק</a>
            <% } %>
        </nav>

        <div style="background: white; max-width: 900px; margin: 0 auto; padding: 30px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
            <h2 style="text-align: center; margin-bottom: 30px;">גלריית המגרשים והקבוצות</h2>
            
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px;">
                <div style="background: #eee; padding: 10px; border-radius: 4px; text-align: center;">
                    <img src="img1.jpg" alt="תמונה 1" style="width: 100%; height: 180px; object-fit: cover; background:#ddd;" />
                    <p>איצטדיון סנטיאגו ברנבאו</p>
                </div>
                <div style="background: #eee; padding: 10px; border-radius: 4px; text-align: center;">
                    <img src="img2.jpg" alt="תמונה 2" style="width: 100%; height: 180px; object-fit: cover; background:#ddd;" />
                    <p>קאמפ נואו</p>
                </div>
                <div style="background: #eee; padding: 10px; border-radius: 4px; text-align: center;">
                    <img src="img3.jpg" alt="תמונה 3" style="width: 100%; height: 180px; object-fit: cover; background:#ddd;" />
                    <p>אימוני הקבוצה</p>
                </div>
                <div style="background: #eee; padding: 10px; border-radius: 4px; text-align: center;">
                    <img src="img4.jpg" alt="תמונה 4" style="width: 100%; height: 180px; object-fit: cover; background:#ddd;" />
                    <p>גמר ליגת האלופות</p>
                </div>
                <div style="background: #eee; padding: 10px; border-radius: 4px; text-align: center;">
                    <img src="img5.jpg" alt="תמונה 5" style="width: 100%; height: 180px; object-fit: cover; background:#ddd;" />
                    <p>קהל האוהדים</p>
                </div>
                <div style="background: #eee; padding: 10px; border-radius: 4px; text-align: center;">
                    <img src="img6.jpg" alt="תמונה 6" style="width: 100%; height: 180px; object-fit: cover; background:#ddd;" />
                    <p>הנפת הגביע</p>
                </div>
            </div>
        </div>
    </form>
</body>
</html>