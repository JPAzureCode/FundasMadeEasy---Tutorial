using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

/// <summary>
/// Summary description for clsSQLFundasCommon
/// </summary>
public class clsSQLFundasCommon
{
    SqlConnection Conn;

	public clsSQLFundasCommon()
	{
        string ConStr = "";

        //FundMadeEasyData Database
        ConStr = ConfigurationSettings.AppSettings["ConStrSQL"].ToString();
        Conn = new SqlConnection(ConStr);
        Conn.Open();
	}

    public string RegisterHTML()
    {
        //<br /><br />
        //<div class="highlightregister">
        //If You are looking to learn Programmer level SQL, Click to <a class="topic" href="RegisterUser.aspx">Register</a>       
        //</div>
        //<br /><br />

        //string strIneractiveSQLMenu = "<!-- Register for Programmer Level -->";

        //strIneractiveSQLMenu += "\n\t\t<br /><br />";
        ////strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "register" + Convert.ToChar(34) + ">"; // + class=" + Convert.ToChar(34) + "highlightregister" + Convert.ToChar(34) + ">";
        //strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "highlightregister" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\tLearn Programmer level SQL - Free ";

        //strIneractiveSQLMenu += "<a href=" + Convert.ToChar(34) + "LoginTutorial.aspx" + Convert.ToChar(34) + ">Registration</a>";

        //strIneractiveSQLMenu += "\n\t\t</div>";
        //strIneractiveSQLMenu += "\n\t\t<br /><br />";

        string strIneractiveSQLMenu = "";

        return strIneractiveSQLMenu;
    }

    public string FooterTextCode()
    {
        string strFooterPath = "http://www.FundasMadeEasy.com/AboutUs/";
        //string strFooterPath = "http://localhost/FundasMadeEasy%20%20-%20Tutorial/AboutUs/";

        //While using the website, we expect you to have read and agreed our Copy Right and Privacy Policy.
        //Copyright &copy; 2013 by FundasMadeEasy. All Rights Reserved.

        //<div id="footerTextInfo">
        string strFooterText = "<div id=" + Convert.ToChar(34) + "footerText" + Convert.ToChar(34) + ">";
        
        //strFooterText += "\nFundasMadeEasy.com is optimized for learning, testing, and training. <br>" +
        //        "\nTutorials, references, and examples are constantly reviewed to avoid errors, but we cannot warrant full correctness of all content.<br>" +
        //        "\nWhile using this site, you agree to have read and accepted our" +
        //        "\n<a href='aboutUs/TermsOfUse.aspx'>terms of use</a> and " +
        //        "\n<a href='aboutUs/PrivacyPolicy.aspx'>privacy policy</a>.<br> " +
        //        "\n<a href='aboutUs/copyright.aspx'>Copyright 2013</a> by Easy Solutions. All Rights Reserved.<br><br> ";

        strFooterText += "\nWe expect you to have read and agreed our " +
            "<a href=" + Convert.ToChar(34) + strFooterPath + "CopyRight.aspx" + Convert.ToChar(34) + ">copy right</a> and " +
            "<a href=" + Convert.ToChar(34) + strFooterPath + "PrivacyPolicy.aspx" + Convert.ToChar(34) + "> privacy policy</a>, to use the Website. <br>" +
                "\nCopyright &copy; 2015 by FundasMadeEasy. All Rights Reserved.<br>";


        strFooterText += "</div>";

        ///***** GoggleAnalysticsScript ****/
        //strFooterText += "\n\t " + GoggleAnalysticsScript();

        return strFooterText;

    }

    public string GetClientIP()
    {
        string result = string.Empty;
        string ip = HttpContext.Current.Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
        if (!string.IsNullOrEmpty(ip))
        {
            string[] ipRange = ip.Split(',');
            int le = ipRange.Length - 1;
            result = ipRange[0];
        }
        else
        {
            result = HttpContext.Current.Request.ServerVariables["REMOTE_ADDR"];
        }

        return result;
    }

    public void UpdateBrowserStatistics(System.Web.HttpBrowserCapabilities browser)
    {
        //try
        //{
            //string strBrowserType = browser.Type;
            //string strBrowserName = browser.Browser;
            //string strBrowserVersion = browser.Version;
            //string strBrowserMajorVersion = browser.MajorVersion.ToString();
            //string strBrowserMinorVersion = browser.MinorVersion.ToString();

            //string strOSVerion = getOSInfo();

            string ClientIP = GetClientIP();

            SqlCommand Cmd = new SqlCommand();

            //string strSQL = "Insert into BrowserStatistics (DateOfVisit, BrowserType, BrowserName, BrowserVersion, BrowserMajorVersion, BrowserMinorVersion, VisitorOSUsed,ClientIP)" +
            //    " values('" + DateTime.Now.ToString("dd-MMM-yyyy") + "','" + strBrowserType + "','" + strBrowserName + "','" + strBrowserVersion + "','" +
            //    strBrowserMajorVersion + "','" + strBrowserMinorVersion + "','" + strOSVerion + "','" + ClientIP + "')";

            string strSQL = "Insert into BrowserStatistics (DateOfVisit, ClientIP) " +
                            " values('" + DateTime.Now.ToString("dd-MMM-yyyy") + "','" + ClientIP + "')";
            Cmd.CommandText = strSQL;
            Cmd.Connection = Conn;
            Cmd.ExecuteNonQuery();

            Cmd.Dispose();
        //}
        //catch
        //{

        //}

    }

    string getOSInfo()
    {
        //Get Operating system information.
        OperatingSystem os = Environment.OSVersion;
        //Get version information about the os.
        Version vs = os.Version;

        //Variable to hold our return value
        string operatingSystem = "";

        if (os.Platform == PlatformID.Win32Windows)
        {
            //This is a pre-NT version of Windows
            switch (vs.Minor)
            {
                case 0:
                    operatingSystem = "95";
                    break;
                case 10:
                    if (vs.Revision.ToString() == "2222A")
                        operatingSystem = "98SE";
                    else
                        operatingSystem = "98";
                    break;
                case 90:
                    operatingSystem = "Me";
                    break;
                default:
                    break;
            }
        }
        else if (os.Platform == PlatformID.Win32NT)
        {
            switch (vs.Major)
            {
                case 3:
                    operatingSystem = "NT 3.51";
                    break;
                case 4:
                    operatingSystem = "NT 4.0";
                    break;
                case 5:
                    if (vs.Minor == 0)
                        operatingSystem = "2000";
                    else
                        operatingSystem = "XP";
                    break;
                case 6:
                    if (vs.Minor == 0)
                        operatingSystem = "Vista";
                    else
                        operatingSystem = "7";
                    break;
                default:
                    break;
            }
        }

        //Make sure we actually got something in our OS check
        //We don't want to just return " Service Pack 2" or " 32-bit"
        //That information is useless without the OS version.
        if (operatingSystem != "")
        {
            //Got something.  Let's prepend "Windows" and get more info.
            operatingSystem = "Windows " + operatingSystem;
            //See if there's a service pack installed.
            if (os.ServicePack != "")
            {
                //Append it to the OS name.  i.e. "Windows XP Service Pack 3"
                operatingSystem += " " + os.ServicePack;
            }
            //Append the OS architecture.  i.e. "Windows XP Service Pack 3 32-bit"
            //operatingSystem += " " + getOSArchitecture().ToString() + "-bit";
        }

        //Check for windows 8
        if ((vs.Major >= 6) && (vs.Minor >= 2))
        {
            operatingSystem = "Windows 8";
        }

        //Return the information we've gathered.
        return operatingSystem;
    }

    public void AddHitsToDB(string WebPageName, string strTutorial)
    {
        
        try
        {
            SqlCommand Cmd = new SqlCommand();

            string strSQL = "";

            //Get the IP user has logged IN
            string strClientIP = GetClientIP();

            if (CheckForRecord(WebPageName, strClientIP)) //If the record Exists
            {
                //get Hit Count
                int intViewCount = GetCountFromDB(WebPageName);

                //Increment the Counter
                intViewCount++;

                strSQL = "Update ImpressionTBL set ViewCount = " + intViewCount +
                            " Where WebpageName = '" + WebPageName + "'" +
                            " and ClientIP = '" + strClientIP + "'" +
                            " and HitDate = '" + DateTime.Now.ToString("dd-MMM-yyyy") + "'";
            }
            else
            {
                strSQL = "Insert into ImpressionTBL (WebpageName, HitDate, ClientIP, Tutorial, ViewCount)" +
                    " values('" + WebPageName + "','" + DateTime.Now.ToString("dd-MMM-yyyy") + "','" + strClientIP + "','" + strTutorial + "', 1)";
            }

            Cmd.CommandText = strSQL;
            Cmd.Connection = Conn;
            int numRows = Cmd.ExecuteNonQuery();

            //txtSQLInsert.Text = numRows + " Rows Affected";

            Cmd.Dispose();
        }
        catch
        {

        } 
    }

    public Boolean CheckForRecord(string WebPageName, string strClientIP)
    {
        SqlCommand Cmd = new SqlCommand();

        Cmd.CommandText = "Select WebPageName  from ImpressionTBL Where WebpageName = '" + WebPageName + "'" +
                                " and ClientIP = '" + strClientIP + "'" + 
                                " and HitDate = '" + DateTime.Now.ToString("dd-MMM-yyyy") + "'";

        Cmd.Connection = Conn;
        IDataReader DR = Cmd.ExecuteReader();

        //txtSQLInsert.Text = numRows + " Rows Affected";
        if (DR.Read())
        {
            DR.Close();
            Cmd.Dispose();

            return true;
        }
        else
        {
            DR.Close();
            Cmd.Dispose();

            return false;
        }
    }

    public Boolean CheckIPForLogin(string strLearnerID, string strClientIP)
    {
        SqlCommand Cmd = new SqlCommand();

        Cmd.CommandText = "Select LoginID  from LearnerIPs Where LoginID = '" + strLearnerID + "'" +
                                " and ClientIP = '" + strClientIP + "'";

        Cmd.Connection = Conn;
        IDataReader DR = Cmd.ExecuteReader();

        //txtSQLInsert.Text = numRows + " Rows Affected";
        if (DR.Read())
        {
            DR.Close();
            Cmd.Dispose();

            return true;
        }
        else
        {
            DR.Close();
            Cmd.Dispose();

            return false;
        }

    }

    public int GetCountFromDB(string WebPageName)
    {
        SqlCommand Cmd = new SqlCommand();

        Cmd.CommandText = "Select ViewCount from ImpressionTBL where WebpageName = '" + WebPageName + "'" +
                                " and HitDate = '" + DateTime.Now.ToString("dd-MMM-yyyy") + "'";
        Cmd.Connection = Conn;
        var strData = Cmd.ExecuteScalar();

        //txtSQLInsert.Text = numRows + " Rows Affected";
        if (strData != null)
        {

            Cmd.Dispose();

            return (int)strData;
        }
        else
        {

            Cmd.Dispose();

            return 0;
        }
    }

    public string SQLMetaTags()
    {        
        //<meta name="google-site-verification" content="">
        //<meta name="Keywords" content="HTML,CSS,JavaScript,Intearactive SQL,SQL Inetractive,SQL Online,jQuery,XML,AJAX,ASP.NET,W3C,tutorials,programming,learning,guide,primer,lessons,school,howto,reference,examples,source code,demos,color tables,Cascading Style Sheets,Active Server Pages,Programming,Development,Training">
        //<meta name="Description" content="Free HTML CSS JavaScript DOM jQuery XML AJAX ASP .NET PHP SQL Tutorials, References, Examples for websites, web apps.. building."> 
        //<meta name="publisher" content="Easy Solutions">
        //<meta name="googlebot" content="ALL">
        //<meta name="author" content="JP">
        //<meta name="alexaVerifyID" content="G_UO85JFHCVSjfIWDv-bOKJWM0c" />
        //<link rel="shortcut icon" href="http://www.fundasmadeeasy.com/favicon.ico" type="image/x-icon">

        string strIneractiveSQLMenu = "<!-- Meta tags -->";

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "google-site-verification" + Convert.ToChar(34) + " content=" + Convert.ToChar(34) + Convert.ToChar(34) + " />";

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "Keywords" + Convert.ToChar(34) + " content=" + Convert.ToChar(34)
            + "SQL Tutorial,Advanced SQL,SQL Advanced,Complex SQL,SQL Complex,Interactive SQL,SQL Interactive,SQL Online,HTML,CSS,JavaScript,jQuery,XML,AJAX,ASP.NET,tutorials,programming,learning,guide,primer,lessons,school,howto,reference,examples,source code,demos,color tables,Cascading Style Sheets,Active Server Pages,Programming,Development,Training" 
            + Convert.ToChar(34) + " />";

        /*SQL Tutorial and an online reference portal for people ranging from beginers to experts. 
        Interactive SQl is the first of the many current technologies to be provided as a free tool 
        for IT Professionals. Covers from basics to advanced concepts of SQL Syntax, 
        SELECT, INSERT, DELETE, UPDATE, DROP, TRUNCATE, DISTINCT, ORDER BY, GROUP BY, WHERE clauses. */
        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "Description" + Convert.ToChar(34) + " content=" + Convert.ToChar(34)
            + "SQL Tutorial and an online reference portal for people ranging from beginers to experts. "  
            + " Interactive SQL is the first of the many current technologies to be provided as a free tool "  
            + " for IT Professionals. Covers from basics to advanced concepts of SQL Syntax, " 
            + " SELECT, INSERT, DELETE, UPDATE, DROP, TRUNCATE, DISTINCT, ORDER BY, GROUP BY, WHERE clauses." 
            + Convert.ToChar(34) + " />";

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "publisher" + Convert.ToChar(34) + " content=" + Convert.ToChar(34)+ "Easy Solutions" + Convert.ToChar(34) + " />";

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "googlebot" + Convert.ToChar(34) + " content=" + Convert.ToChar(34) + "ALL" + Convert.ToChar(34) + " />";

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "author" + Convert.ToChar(34) + " content=" + Convert.ToChar(34) + "JP" + Convert.ToChar(34) + " />";

        //strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "alexaVerifyID" + Convert.ToChar(34) + " content=" + Convert.ToChar(34) + "G_UO85JFHCVSjfIWDv-bOKJWM0c" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t<link rel=" + Convert.ToChar(34) + "shortcut icon" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + "http://www.fundasmadeeasy.com/FundaBanner/faviFME2.ico" + Convert.ToChar(34) + " />";


        return strIneractiveSQLMenu;
    }

    //FundasMadeEasy Top Banner
    public string FundasTopBanner(string strURL)
    {
        //<div style="height:70px;">
        //<div id="topBanner" style="background-color: #D4D4CA">
			
        //    <a href="http://www.fundasmadeeasy.com/">
        //    <img src="../FundaBanner/FundaBanner.jpg" style="border:0;margin-top:5px;" ></a>
        //     <br /><br />
            
        //</div>
        //</div> height:92px;


    //<!-- FundasMadeEasy Top Banner -->
    //<div id="topBanner" style="">
    //    <div class="topleft">
    //    <a href="http://www.fundasmadeeasy.com/">
    //    <img src="FundaBanner/logo.png" style="border:0;margin-top:0px;margin-left: 13px;">
    //    </a>
    //    </div>
    //    <div class="topright">
    //    <!--<a href="#"><img src="ADImages/AD-TopMiddle2.jpg" style="border:0;width: 400px;float: left;margin-left: 61px;margin-top: 28px;"></a>-->

 

    //    <div style="float:right; width: 150px;">
    //                <a href="#"><img src="sicons/fb.png" ></a>
    //                <a href="#"><img src="sicons/tw.png" ></a>
    //                <a href="#"><img src="sicons/g+.png" ></a>

    //                <br /><br />
                
    //        <iframe src="http://www.facebook.com/plugins/like.php?href=http%3A%2F%2Fwww.FundasMadeEasy.com&amp;layout=standard&amp;show_faces=true&amp;width=450&amp;action=like&amp;colorscheme=light&amp;height=80" 
    //        scrolling="no" frameborder="0" style="border:none; overflow:hidden; width:100%; height:80px;" allowTransparency="true"></iframe>
    //        <style>.fbook{position: absolute; font-color:#ddd; top:-1668px; font-size:10;}</style></style>           
    //        <style>.fbook-style_map:initreaction=10false_attempt10-border</style><style>closemap"init"if=fb_connect-start="25"check_bandwith</style>

                //<iframe src='http://www.facebook.com/plugins/like.php?href=http%3A%2F%2Fwww.FundasMadeEasy.com&amp;layout=button_count&amp;show_faces=true&amp;width=450&amp;action=like&amp;colorscheme=light&amp;height=80' 
                //    scrolling='no' frameborder='0' style='border:none; overflow:hidden; width:100%; height:80px;' allowTransparency='true'></iframe>
                //<style>.fbook{position: absolute; font-color:#ddd; top:-1668px; font-size:10;}</style>
                //</style>

                //<style>.fbook-style_map:initreaction=10false_attempt10-border</style><style>closemap'init'if=fb_connect-start='25'check_bandwith</style>
         
    //    </div>
    //    </div>
    //</div>

    //<iframe src="http://www.facebook.com/plugins/like.php?href=http%3A%2F%2Fwww.facebook.com/FundasMadeEasy2Ads+&amp;width&amp;layout=button_count&amp;action=like&amp;show_faces=false&amp;share=false&amp;height=21" 
    //scrolling="no" frameborder="0" style="border:none; overflow:hidden; height:21px;" allowTransparency="true"></iframe>

    //    <iframe src='http://www.facebook.com/plugins/like.php?href=http%3A%2F%2Fwww.facebook.com/FundasMadeEasy2Ads+&amp;width&amp;layout=button_count&amp;action=like&amp;show_faces=false&amp;share=false&amp;height=21' 
    //scrolling='no' frameborder='0' style='border:none; overflow:hidden; height:21px;" allowTransparency="true'></iframe>

        //Alexa Metrics Javascript
        
        string  strIneractiveSQLMenu = "\n<!-- Start Alexa Certify Javascript -->" +
            "\n <script type='text/javascript'> " +
            "\n _atrk_opts = { atrk_acct:'AOCPi1a8Dy00E9', domain:'fundasmadeeasy.com',dynamic: true}; " +
            "\n (function() { var as = document.createElement('script'); as.type = 'text/javascript'; as.async = true; " +
            "\n as.src = 'https://d31qbv1cthcecs.cloudfront.net/atrk.js'; var s = document.getElementsByTagName('script')[0];s.parentNode.insertBefore(as, s); })(); " +
            "\n </script> " +
            "\n <noscript><img src='https://d5nxst8fruw4z.cloudfront.net/atrk.gif?account=AOCPi1a8Dy00E9' style='display:none' height='1' width='1' alt='' /></noscript> " +
            "\n <!-- End Alexa Certify Javascript --> \n\n";

         strIneractiveSQLMenu += "<!-- FundasMadeEasy Top Banner -->";

        //strIneractiveSQLMenu += "\n<div style=" + Convert.ToChar(34) + "height:113px;" + Convert.ToChar(34) + ">";
        //strIneractiveSQLMenu += "\n<div id=" + Convert.ToChar(34) + "top" + Convert.ToChar(34) + ">";
        strIneractiveSQLMenu += "\n\t<div id=" + Convert.ToChar(34) + "topBanner" + Convert.ToChar(34) + ">"; // style="
        //+ Convert.ToChar(34) + "background-color:#D4D4CA;" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "topleft" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t\t<a href=" + Convert.ToChar(34) + "http://www.FundasMadeEasy.com" + Convert.ToChar(34) + ">";


        strIneractiveSQLMenu += "\n\t\t\t<img src=" + Convert.ToChar(34) + "../FundaBanner/logo.png" + Convert.ToChar(34)
                                    + " style=" + Convert.ToChar(34) + "border:0;margin-top:0px;margin-left: 13px;" + Convert.ToChar(34) + ">";
        ////" height="  + Convert.ToChar(34) +  "113px"  + Convert.ToChar(34) +  
        ////" width="  + Convert.ToChar(34) +  "1100px" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t\t</a>";

        strIneractiveSQLMenu += "\n\t\t</div>";

        strIneractiveSQLMenu += "\n\t<div class=" + Convert.ToChar(34) + "topright" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "float:right; width: 150px;" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t\t<a " +
                "\n\t\t\t href=" + Convert.ToChar(34) + "http://www.facebook.com/sharer.php?u=" + strURL + Convert.ToChar(34) +
                "\n\t\t\t target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) +
                "\n\t\t\t title=" + Convert.ToChar(34) + "Click to share" + Convert.ToChar(34) + "><img src=" + Convert.ToChar(34) + "../sicons/fb.png" + Convert.ToChar(34) + " />" +
            "\n\t\t\t</a>";
        strIneractiveSQLMenu += "\n\t\t\t<a " +
                "\n\t\t\t href=" + Convert.ToChar(34) + "http://twitter.com/share?text=An%20intersting%20Webpage&url=" + strURL + Convert.ToChar(34) +
                "\n\t\t\t target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) +
                "\n\t\t\t title=" + Convert.ToChar(34) + "Click to post to Twitter" + Convert.ToChar(34) + "><img src=" + Convert.ToChar(34) + "../sicons/tw.png" + Convert.ToChar(34) + " />" +
            "\n\t\t\t</a>";
        strIneractiveSQLMenu += "\n\t\t\t<a " +
                "\n\t\t\t href=" + Convert.ToChar(34) + "https://plus.google.com/share?url=" + strURL + Convert.ToChar(34) +
                "\n\t\t\t target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) +
                "\n\t\t\t title=" + Convert.ToChar(34) + "Click to share" + Convert.ToChar(34) + "><img src=" + Convert.ToChar(34) + "../sicons/g24.png" + Convert.ToChar(34) + " />" +
            "\n\t\t\t</a>";

        strIneractiveSQLMenu += "\n\t\t\t<br />" +
           "\n\t\t\t<div style=" + Convert.ToChar(34) + "margin-top:45px;margin-left:55px;" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t\t<iframe src='http://www.facebook.com/plugins/like.php?href=http%3A%2F%2Fwww.facebook.com/FundasMadeEasy2Ads+&amp;width&amp;layout=button_count&amp;action=like&amp;show_faces=false&amp;share=false&amp;height=21' " +
                                "\n\t\t\t scrolling='no' frameborder='0' style='border:none; overflow:hidden; height:21px;' allowTransparency='true'></iframe>";

        strIneractiveSQLMenu += "\n\t\t</div>";
        strIneractiveSQLMenu += "\n\t</div>";
        strIneractiveSQLMenu += "\n\t</div>";

        // div clear both
        //strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "clear:both;" + Convert.ToChar(34) + "></div>";
        //strIneractiveSQLMenu += "\n</div>";


        //strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "clear:both;" + Convert.ToChar(34) + "></div>";

        //return strIneractiveSQLMenu;

        //Welcome Message
        strIneractiveSQLMenu += "\n\t<!-- Welcome Message -->";


        //strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "welcome" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t<table>";
        //strIneractiveSQLMenu += "\n\t\t\t<tr><td>&nbsp;<td></tr><tr><td>&nbsp;</td></tr>";
        //strIneractiveSQLMenu += "\n\t\t\t<tr>";
        //strIneractiveSQLMenu += "\n\t\t\t\t<td><b>Welcome: </b></td>";

        //clsSQLInteractive objSQLInteractive = new clsSQLInteractive();
        //objSQLInteractive.OpenDBConnection("FundMadeEasyData");
        //string strFirstName = objSQLInteractive.GetWelcomeName(strLearnerEmailID);
        //objSQLInteractive.DisposeObjects(); objSQLInteractive = null;

        //strIneractiveSQLMenu += "\n\t\t\t\t<td><b><font color=" + Convert.ToChar(34) + "red" + Convert.ToChar(34) + ">" + strFirstName + "</font></b></td>";
        //strIneractiveSQLMenu += "\n\t\t\t\t</tr><tr><td>&nbsp;&nbsp;</td>";
        //strIneractiveSQLMenu += "\n\t\t\t\t<td><a href=" + Convert.ToChar(34) + "LogOut.aspx" + Convert.ToChar(34) + "><b> Log Out <b></a></td>";
        //strIneractiveSQLMenu += "\n\t\t\t\t<td>&nbsp;</td>";

        //strIneractiveSQLMenu += "\n\t\t\t</tr>";
        //strIneractiveSQLMenu += "\n\t\t</table>";

        //strIneractiveSQLMenu += "\n\t\t</div>";


        strIneractiveSQLMenu += "\n\t</div>"; //Endn Of div with topBanner


        return strIneractiveSQLMenu;
    }

    //FundasMadeEasy Top Banner
    public string FundasTopBannerAfterLogin(string strLearnerEmailID, string strURL)
    {
        /*
	<div id="topBanner" style="">
		<div class="topleft">
		<a href="http://www.fundasmadeeasy.com/">
		<img src="FundaBanner/logo.png" style="border:0;margin-top:0px;margin-left: 13px;">
		</a>
		</div>
		<div class="topright">
		<!--<a href="#"><img src="ADImages/AD-TopMiddle2.jpg" style="border:0;width: 400px;float: left;margin-left: 61px;margin-top: 28px;"></a>-->

        
        <div style="float:right; width: 150px;">
                    <a href="#"><img src="sicons/fb.png" ></a>
                    <a href="#"><img src="sicons/tw.png" ></a>
                    <a href="#"><img src="sicons/g+.png" ></a>

                    <br /><br />
                
            <iframe src='http://www.facebook.com/plugins/like.php?href=http%3A%2F%2Fwww.FundasMadeEasy.com&amp;layout=standard&amp;show_faces=true&amp;width=450&amp;action=like&amp;colorscheme=light&amp;height=80' 
            scrolling='no' frameborder='0' style='border:none; overflow:hidden; width:100%; height:80px;' allowTransparency='true'></iframe>
            <style>.fbook{position: absolute; font-color:#ddd; top:-1668px; font-size:10;}</style></style>           
            <style>.fbook-style_map:initreaction=10false_attempt10-border</style><style>closemap'init'if=fb_connect-start='25'check_bandwith</style>

         
        </div>
		</div>
	</div>         
     */
        //Alexa Metrics Javascript

        string strIneractiveSQLMenu = "\n<!-- Start Alexa Certify Javascript -->" +
            "\n <script type='text/javascript'> " +
            "\n _atrk_opts = { atrk_acct:'AOCPi1a8Dy00E9', domain:'fundasmadeeasy.com',dynamic: true}; " +
            "\n (function() { var as = document.createElement('script'); as.type = 'text/javascript'; as.async = true; " +
            "\n as.src = 'https://d31qbv1cthcecs.cloudfront.net/atrk.js'; var s = document.getElementsByTagName('script')[0];s.parentNode.insertBefore(as, s); })(); " +
            "\n </script> " +
            "\n <noscript><img src='https://d5nxst8fruw4z.cloudfront.net/atrk.gif?account=AOCPi1a8Dy00E9' style='display:none' height='1' width='1' alt='' /></noscript> " +
            "\n <!-- End Alexa Certify Javascript --> \n\n";

        strIneractiveSQLMenu += "<!-- FundasMadeEasy Top Banner -->";

        //strIneractiveSQLMenu += "\n<div style=" + Convert.ToChar(34) + "height:113px;" + Convert.ToChar(34) + ">";
        //strIneractiveSQLMenu += "\n<div id=" + Convert.ToChar(34) + "top" + Convert.ToChar(34) + ">";
        strIneractiveSQLMenu += "\n\t<div id=" + Convert.ToChar(34) + "topBanner" + Convert.ToChar(34) + ">"; // style="
        //+ Convert.ToChar(34) + "background-color:#D4D4CA;" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "topleft" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t\t<a href=" + Convert.ToChar(34) + "http://www.FundasMadeEasy.com" + Convert.ToChar(34) + ">";


        strIneractiveSQLMenu += "\n\t\t\t<img src=" + Convert.ToChar(34) + "../FundaBanner/logo.png" + Convert.ToChar(34)
                                    + " style=" + Convert.ToChar(34) + "border:0;margin-top:0px;margin-left: 13px;" + Convert.ToChar(34) + ">";
        ////" height="  + Convert.ToChar(34) +  "113px"  + Convert.ToChar(34) +  
        ////" width="  + Convert.ToChar(34) +  "1100px" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t\t</a>";

        strIneractiveSQLMenu += "\n\t\t</div>";

        strIneractiveSQLMenu += "\n\t<div class=" + Convert.ToChar(34) + "topright" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "float:right; width: 150px;" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t\t<a " +
                "\n\t\t\t href=" + Convert.ToChar(34) + "http://www.facebook.com/sharer.php?u=" + strURL + Convert.ToChar(34) +
                "\n\t\t\t target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) +
                "\n\t\t\t title=" + Convert.ToChar(34) + "Click to share" + Convert.ToChar(34) + "><img src=" + Convert.ToChar(34) + "../sicons/fb.png" + Convert.ToChar(34) + " />" +
            "\n\t\t\t</a>";
        strIneractiveSQLMenu += "\n\t\t\t<a " +
                "\n\t\t\t href=" + Convert.ToChar(34) + "http://twitter.com/share?text=An%20intersting%20Webpage&url=" + strURL + Convert.ToChar(34) +
                "\n\t\t\t target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) +
                "\n\t\t\t title=" + Convert.ToChar(34) + "Click to post to Twitter" + Convert.ToChar(34) + "><img src=" + Convert.ToChar(34) + "../sicons/tw.png" + Convert.ToChar(34) + " />" +
            "\n\t\t\t</a>";
        strIneractiveSQLMenu += "\n\t\t\t<a " +
                "\n\t\t\t href=" + Convert.ToChar(34) + "https://plus.google.com/share?url=" + strURL + Convert.ToChar(34) +
                "\n\t\t\t target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) +
                "\n\t\t\t title=" + Convert.ToChar(34) + "Click to share" + Convert.ToChar(34) + "><img src=" + Convert.ToChar(34) + "../sicons/g24.png" + Convert.ToChar(34) + " />" +
            "\n\t\t\t</a>";

        strIneractiveSQLMenu += "\n\t\t\t<br />" +
           "\n\t\t\t<div style=" + Convert.ToChar(34) + "margin-top:45px;margin-left:55px;" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t\t<iframe src='http://www.facebook.com/plugins/like.php?href=http%3A%2F%2Fwww.facebook.com/FundasMadeEasy2Ads+&amp;width&amp;layout=button_count&amp;action=like&amp;show_faces=false&amp;share=false&amp;height=21' " +
                                "\n\t\t\t scrolling='no' frameborder='0' style='border:none; overflow:hidden; height:21px;' allowTransparency='true'></iframe>";

        strIneractiveSQLMenu += "\n\t\t</div>";
        strIneractiveSQLMenu += "\n\t</div>";
        strIneractiveSQLMenu += "\n\t</div>";

        // div clear both
        //strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "clear:both;" + Convert.ToChar(34) + "></div>";
        //strIneractiveSQLMenu += "\n</div>";

        
        //strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "clear:both;" + Convert.ToChar(34) + "></div>";
         
        //return strIneractiveSQLMenu;

        //Welcome Message
        strIneractiveSQLMenu += "\n\t<!-- Welcome Message -->";


        //strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "welcome" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t<table>";
        //strIneractiveSQLMenu += "\n\t\t\t<tr><td>&nbsp;<td></tr><tr><td>&nbsp;</td></tr>";
        //strIneractiveSQLMenu += "\n\t\t\t<tr>";
        //strIneractiveSQLMenu += "\n\t\t\t\t<td><b>Welcome: </b></td>";

        //clsSQLInteractive objSQLInteractive = new clsSQLInteractive();
        //objSQLInteractive.OpenDBConnection("FundMadeEasyData");
        //string strFirstName = objSQLInteractive.GetWelcomeName(strLearnerEmailID);
        //objSQLInteractive.DisposeObjects(); objSQLInteractive = null;

        //strIneractiveSQLMenu += "\n\t\t\t\t<td><b><font color=" + Convert.ToChar(34) + "red" + Convert.ToChar(34) + ">" + strFirstName + "</font></b></td>";
        //strIneractiveSQLMenu += "\n\t\t\t\t</tr><tr><td>&nbsp;&nbsp;</td>";
        //strIneractiveSQLMenu += "\n\t\t\t\t<td><a href=" + Convert.ToChar(34) + "LogOut.aspx" + Convert.ToChar(34) + "><b> Log Out <b></a></td>";
        //strIneractiveSQLMenu += "\n\t\t\t\t<td>&nbsp;</td>";

        //strIneractiveSQLMenu += "\n\t\t\t</tr>";
        //strIneractiveSQLMenu += "\n\t\t</table>";

        //strIneractiveSQLMenu += "\n\t\t</div>";
        

        strIneractiveSQLMenu += "\n\t</div>"; //Endn Of div with topBanner        

        return strIneractiveSQLMenu;
    }

    //Additional Footer Code
    public string FundaFooterCode()
    {
        string strIneractiveSQLMenu = "";// "<!-- Put any Footer Links here, it will be made available in all pages -->\n";
        //strIneractiveSQLMenu += "<!-- FundasMadeEasy Footer Common Code, write in clsSQLFundasMenu : FundaFooterCode(); -->\n";

        return strIneractiveSQLMenu;
    }

    public void DisposeObject()
    {
        //Closing DB Connection
        Conn.Close();

        Conn = null;
    }
}