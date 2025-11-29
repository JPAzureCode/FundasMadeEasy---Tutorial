using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for clsCSSFundaMenu
/// </summary>
public class clsCSSFundaMenu
{
	public clsCSSFundaMenu()
	{
		//
		// TODO: Add constructor logic here
		//
	}

    //string strFullPath = "http://www.FundasMadeEasy.com/Funda_CSS/";
    string strFullPath = "http://localhost/FundasMadeEasy%20%20-%20Tutorial/Funda_CSS/";

    //string strADPath = "http://www.FundasMadeEasy.com/AD Images123/";
    //string strADPath = "http://localhost/FundasMadeEasy%20%20-%20Tutorial/AD Images123/";

    public string CSSMetaTags()
    {
        //<meta name="google-site-verification" content="">
        //<meta name="Keywords" content="HTML,CSS,JavaScript,Intearactive SQL,SQL Inetractive,SQL Online,jQuery,XML,AJAX,ASP.NET,W3C,tutorials,programming,learning,guide,primer,lessons,school,howto,reference,examples,source code,demos,color tables,Cascading Style Sheets,Active Server Pages,Programming,Development,Training">
        //<meta name="Description" content="Free HTML CSS JavaScript DOM jQuery XML AJAX ASP .NET PHP SQL Tutorials, References, Examples for websites, web apps.. building."> 
        //<meta name="publisher" content="Easy Solutions">
        //<meta name="googlebot" content="ALL">
        //<meta name="author" content="JP">
        //<link rel="shortcut icon" href="http://www.fundasmadeeasy.com/favicon.ico" type="image/x-icon">

        string strIneractiveSQLMenu = "<!-- Meta tags -->";

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "google-site-verification" + Convert.ToChar(34) + " content=" + Convert.ToChar(34) + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "Keywords" + Convert.ToChar(34) + " content=" + Convert.ToChar(34)
            + "HTML,CSS,JavaScript,SQL Online,jQuery,XML,AJAX,ASP.NET,W3C,tutorials,programming,learning,guide,primer,lessons,school,howto,reference,examples,source code,demos,color tables,Cascading Style Sheets,Active Server Pages,Programming,Development,Training"
            + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "Description" + Convert.ToChar(34) + " content=" + Convert.ToChar(34)
            + "Free HTML CSS JavaScript DOM jQuery XML AJAX ASP .NET PHP SQL Tutorials, References, Examples for websites, web apps.. building."
            + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "publisher" + Convert.ToChar(34) + " content=" + Convert.ToChar(34) + "Easy Solutions" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "googlebot" + Convert.ToChar(34) + " content=" + Convert.ToChar(34) + "ALL" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "author" + Convert.ToChar(34) + " content=" + Convert.ToChar(34) + "JP" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t<link rel=" + Convert.ToChar(34) + "shortcut icon" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + "http://www.fundasmadeeasy.com/FundaBanner/faviFME2.ico" + Convert.ToChar(34) + ">";

        return strIneractiveSQLMenu;
    }

    //Left Menu of SQL Tutorial
    public string GetCSSTutorialLeftMenu(string strWebPage)
    {
        string strLeftMenu = "";
        //if (strSQLLevel.ToString().ToLower() == "basic")
        //{

        //CSS Tutorial
        string[,] arrLeftMenu = new String[,]
            {
                {"CSS HOME", ""},      
                {"CSS Intro", ""},
                {"CSS Syntax", ""}
 
            };

        //CSS3
        //string[,] arrLeftMenu2 = new String[,]
        //{
        //  {"HTML5 Introduction", ".aspx"},      
        //  {"HTML5 New Elements", ".aspx"},

        //};

        //HTML Reference
        //string[,] arrLeftMenu2 = new String[,]
        //{
        //  {"HTML Tags", ".aspx"},      
        //  {"HTML Events", ".aspx"}, //Reffer W3Schools.com
        //// {"HTML Media", ".aspx"}, //Reffer W3Schools.com
        ////{"HTML Canvas", ".aspx"}, //Reffer W3Schools.com
        ////{"HTML Audio/Video", ".aspx"}, //Reffer W3Schools.com
        ////{"HTML Color Picker", ".aspx"},
        //  {"HTML ASCII", ".aspx"},
        ////{"HTML Symbols", ".aspx"}, //Reffer W3Schools.com
        ////{"HTML Lang Codes", ".aspx"}, //Reffer W3Schools.com
        //  {"HTML Messages", ".aspx"}, //Reffer W3Schools.com
        //  {"HTML Methods", ".aspx"}, //Reffer W3Schools.com
        ////{"HTML Objects", ".aspx"}, //Reffer W3Schools.com
        ////{"HTML Audio", ".aspx"}, //Reffer W3Schools.com
        ////{"HTML Audio", ".aspx"}, //Reffer W3Schools.com

        //};

        strLeftMenu = "\t<h2 class=" + Convert.ToChar(34) + "left" + Convert.ToChar(34) + ">" +
                                        "<span class=" + Convert.ToChar(34) + "leftheader" + Convert.ToChar(34) + "> CSS Tutorial</span></h2>\n";
        for (int i = 0; i < (arrLeftMenu.Length / 2); i++)
        {
            if (arrLeftMenu[i, 1].ToString().ToLower() == strWebPage.ToString().ToLower()) //Make it Bold
                strLeftMenu += "\t\t\t<a href=" + Convert.ToChar(34) + strFullPath + arrLeftMenu[i, 1] + Convert.ToChar(34) +
                            " style=" + Convert.ToChar(34) + "background-color: #175D94;color: #fff;" + Convert.ToChar(34) +
                            " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + "><b>" + arrLeftMenu[i, 0] + "</b></a>\n";
            else
                strLeftMenu += "\t\t\t<a href=" + Convert.ToChar(34) + strFullPath + arrLeftMenu[i, 1] + Convert.ToChar(34) +
                            " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">" + arrLeftMenu[i, 0] + "</a>\n";

        }

        strLeftMenu += "\t<br>";

        //strLeftMenu += "\t<h2 class=" + Convert.ToChar(34) + "left" + Convert.ToChar(34) + ">" +
        //                                "<span class=" + Convert.ToChar(34) + "leftheader" + Convert.ToChar(34) + "> HTML5</span></h2>\n";
        //for (int i = 0; i < (arrLeftMenu2.Length / 2); i++)
        //{
        //    if (arrLeftMenu[i, 1].ToString().ToLower() == strWebPage.ToString().ToLower()) //Make it Bold
        //        strLeftMenu += "\t\t\t<a href=" + Convert.ToChar(34) + arrLeftMenu2[i, 1] + Convert.ToChar(34) +
        //                    " style=" + Convert.ToChar(34) + "background-color: #175D94;color: #fff;" + Convert.ToChar(34) +
        //                    " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + "><b>" + arrLeftMenu2[i, 0] + "</b></a>\n";
        //    else
        //        strLeftMenu += "\t\t\t<a href=" + Convert.ToChar(34) + arrLeftMenu2[i, 1] + Convert.ToChar(34) +
        //                    " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">" + arrLeftMenu2[i, 0] + "</a>\n";

        //}


        //strLeftMenu += "\t<h2 class=" + Convert.ToChar(34) + "left" + Convert.ToChar(34) + ">" +
        //                                "<span class=" + Convert.ToChar(34) + "leftheader" + Convert.ToChar(34) + "> HTML Reference</span></h2>\n";
        //for (int i = 0; i < (arrLeftMenu2.Length / 2); i++)
        //{
        //    if (arrLeftMenu[i, 1].ToString().ToLower() == strWebPage.ToString().ToLower()) //Make it Bold
        //        strLeftMenu += "\t\t\t<a href=" + Convert.ToChar(34) + arrLeftMenu2[i, 1] + Convert.ToChar(34) +
        //                    " style=" + Convert.ToChar(34) + "background-color: #175D94;color: #fff;" + Convert.ToChar(34) +
        //                    " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + "><b>" + arrLeftMenu2[i, 0] + "</b></a>\n";
        //    else
        //        strLeftMenu += "\t\t\t<a href=" + Convert.ToChar(34) + arrLeftMenu2[i, 1] + Convert.ToChar(34) +
        //                    " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">" + arrLeftMenu2[i, 0] + "</a>\n";

        //}
        return strLeftMenu;
    }

}