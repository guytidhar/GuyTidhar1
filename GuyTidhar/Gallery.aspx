<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Gallery.aspx.cs" Inherits="Gallery" %>

<!DOCTYPE html>
<html lang="he" dir="rtl">
<head>
    <meta charset="UTF-8">
    <title>ריאל מדריד - גלריית רגעים היסטוריים</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 0;
            color: #333;
        }
        /* תפריט ניווט */
        .navbar {
            background-color: #112E51;
            padding: 15px;
            text-align: center;
        }
        .navbar a {
            color: white;
            text-decoration: none;
            margin: 0 15px;
            font-size: 18px;
            font-weight: bold;
        }
        .navbar a:hover {
            color: #FEBE10;
        }
        /* כותרת ראשית */
        .header-title {
            text-align: center;
            color: #112E51;
            margin: 30px 0;
        }
        /* עיצוב הגלריה */
        .gallery-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
        }
        /* כרטיסיית תמונה */
        .gallery-card {
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            overflow: hidden;
            transition: transform 0.2s;
        }
        .gallery-card:hover {
            transform: translateY(-5px);
        }
        .gallery-card img {
            width: 100%;
            height: 220px;
            object-fit: cover;
            border-bottom: 3px solid #FEBE10;
        }
        .card-content {
            padding: 15px;
        }
        .card-content h3 {
            margin: 0 0 100px 0;
            color: #112E51;
            font-size: 20px;
        }
        .card-content p {
            margin: 0;
            color: #666;
            font-size: 14px;
            line-height: 1.6;
        }
    </style>
</head>
<body>

    <div class="navbar">
        <a href="Default.aspx">דף הבית</a>
        <a href="About.aspx">אודות</a>
        <a href="Gallery.aspx" style="color: #FEBE10;">גלריה היסטורית</a>
        <a href="Register.aspx">הרשמה</a>
        <a href="Login.aspx">התחברות</a>
    </div>

    <div class="header-title">
        <h1>רגעים גדולים בהיסטוריה של ריאל מדריד</h1>
        <p>גלריית תמונות המספרת את סיפורו של המועדון המעוטר בעולם</p>
    </div>

    <div class="gallery-container">

        <div class="gallery-card">
            <img src="img1.jpg" alt="הקמת המועדון" />
            <div class="card-content">
                <h3>1. ייסוד המועדון (1902)</h3>
                <p>המועדון הוקם רשמית ב-6 במרץ 1902 תחת השם "מועדון הכדורגל מדריד". בשנת 1920 העניק המלך אלפונסו השלושה עשר את התואר "ריאל" (מלכותי) למועדון, ומאז נוסף הכתר לסמל המפורסם.</p>
            </div>
        </div>

        <div class="gallery-card">
            <img src="img2.jpg" alt="אלפרדו די סטפנו" />
            <div class="card-content">
                <h3>2. תור הזהב ודי סטפנו (שנות ה-50)</h3>
                <p>הגעתו של אלפרדו די סטפנו שינתה את פני המועדון. ריאל מדריד שלטה באירופה ללא עוררין וזכתה ב-5 גביעי אירופה הראשונים ברציפות בין השנים 1956 ל-1960, הישג שלא שוחזר מעולם.</p>
            </div>
        </div>

        <div class="gallery-card">
            <img src="img3.jpg" alt="הוולה של זידאן" />
            <div class="card-content">
                <h3>3. ה"וולה" של זידאן בגמר (2002)</h3>
                <p>אחד השערים הגדולים ביותר בתולדות ליגת האלופות. בגמר 2002 מול באייר לברקוזן, זינדין זידאן הניף את רגל שמאל ובעט כדור מדהים מהאוויר ישר לחיבורים, והביא את גביע אירופה התשיעי.</p>
            </div>
        </div>

        <div class="gallery-card">
            <img src="img4.jpg" alt="הדסימה" />
            <div class="card-content">
                <h3>4. ה"דסימה" - הגביע העשירי (2014)</h3>
                <p>אחרי 12 שנות צינוק, ריאל מדריד זכתה בגביע העשירי המונומנטלי (La Décima). רגע השיא היה השער הדרמטי של סרחיו ראמוס בנגיחה בדקה ה-92:48 בגמר מול אתלטיקו מדריד, ששלח את המשחק להארכה.</p>
            </div>
        </div>

        <div class="gallery-card">
            <img src="img5.jpg" alt="שלוש זכיות רצופות" />
            <div class="card-content">
                <h3>5. השילוש הקדוש של זידאן (2016-2018)</h3>
                <p>תחת הדרכתו של זינדין זידאן כמאמן ובהובלתו של כריסטיאנו רונאלדו, ריאל מדריד רשמה הישג חסר תקדים בעידן המודרני וזכתה ב-3 גביעי ליגת האלופות רצופים (2016, 2017, 2018).</p>
            </div>
        </div>

        <div class="gallery-card">
            <img src="img6.jpg" alt="הגביע ה-15" />
            <div class="card-content">
                <h3>6. מלכי אירופה הבלתי מעורערים</h3>
                <p>ריאל מדריד ממשיכה לבסס את מעמדה כקבוצה המצליחה ביותר בהיסטוריה של הכדורגל העולמי עם שבירת שיאים בלתי פוסקת ומספר גביעי אירופה דו-ספרתי שמשאיר את שאר היבשת מאחור.</p>
            </div>
        </div>

    </div>

</body>
</html>