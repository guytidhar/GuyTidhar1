<%@ Page Language="C#" AutoEventWireup="true" CodeFile="About.aspx.cs" Inherits="About" %>

<!DOCTYPE html>
<html lang="he" dir="rtl">
<head>
    <meta charset="UTF-8">
    <title>ריאל מדריד - אודות</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f4f7f6; margin: 0; padding: 0; color: #333; }
        .navbar { background-color: #112E51; padding: 15px; text-align: center; }
        .navbar a { color: white; text-decoration: none; margin: 0 15px; font-size: 18px; font-weight: bold; }
        .navbar a:hover { color: #FEBE10; }
        .container { max-width: 800px; margin: 50px auto; padding: 30px; background: white; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); text-align: center; }
        h1 { color: #112E51; }
        .profile-img { width: 200px; height: 200px; border-radius: 50%; object-fit: cover; border: 4px solid #112E51; margin: 20px 0; }
        p { font-size: 16px; line-height: 1.6; color: #555; }
    </style>
</head>
<body>

    <div class="navbar">
        <a href="Default.aspx">דף הבית</a>
        <a href="About.aspx" style="color: #FEBE10;">אודות</a>
        <a href="Gallery.aspx">גלריה היסטורית</a>
        <a href="Register.aspx">הרשמה</a>
        <a href="Login.aspx">התחברות</a>
    </div>

    <div class="container">
        <h1>אודות האתר</h1>
        <img src="me.jpg" alt="תמונת אודות" class="profile-img" />
        <p>אתר זה הוקם כפרויקט גמר ומטרתו להציג את ההיסטוריה המפוארת של מועדון הכדורגל ריאל מדריד. המערכת כוללת אפשרות לניהול משתמשים (הרשמה והתחברות) השומרת את הנתונים בבסיס נתונים מקומי, לצד גלריה דינמית של הרגעים הגדולים ביותר של המועדון מאז שנת 1902.</p>
    </div>

</body>
</html>