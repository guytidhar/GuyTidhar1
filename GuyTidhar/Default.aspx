<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Default" %>

<!DOCTYPE html>
<html lang="he" dir="rtl">
<head>
    <meta charset="UTF-8">
    <title>ריאל מדריד - דף הבית</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f7f6; margin: 0; padding: 0; color: #333; }
        .navbar { background-color: #112E51; padding: 15px; text-align: center; }
        .navbar a { color: white; text-decoration: none; margin: 0 15px; font-size: 18px; font-weight: bold; }
        .navbar a:hover { color: #FEBE10; }
        .container { max-width: 800px; margin: 50px auto; padding: 30px; background: white; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); text-align: center; }
        h1 { color: #112E51; }
        .welcome-msg { font-size: 20px; color: #666; margin: 20px 0; }
    </style>
</head>
<body>

    <div class="navbar">
        <a href="Default.aspx" style="color: #FEBE10;">דף הבית</a>
        <a href="About.aspx">אודות</a>
        <a href="Gallery.aspx">גלריה היסטורית</a>
        <a href="Register.aspx">הרשמה</a>
        <a href="Login.aspx">התחברות</a>
    </div>

    <div class="container">
        <h1>ברוכים הבאים לאתר האוהדים של ריאל מדריד!</h1>
        <p class="welcome-msg">כאן תוכלו למצוא מידע על המועדון הגדול בעולם, לצפות בגלריית רגעים היסטוריים, להירשם ולהתחבר למערכת.</p>
    </div>

</body>
</html>