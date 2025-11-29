using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for clsHTMLFundasMenu
/// </summary>
public class clsHTMLFundasMenu
{
	public clsHTMLFundasMenu()
	{
		//
		// TODO: Add constructor logic here
		//
	}

    //string strFullPath = "http://www.FundasMadeEasy.com/Funda_HTML/";
    string strFullPath = "http://localhost/FundasMadeEasy%20%20-%20Tutorial/Funda_HTML/";

    //string strADPath = "http://www.FundasMadeEasy.com/AD Images123/";
    //string strADPath = "http://localhost/FundasMadeEasy%20%20-%20Tutorial/AD Images/";

    public string HTMLMetaTags()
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

        /*<meta name="Description" content="HTML Tutorial and an online reference portal for people 
        ranging from beginers to experts.  Interactive HTML is the first of a kind to make it an easy learning experience.
        We provide all the basic HTML Concepts and have given the syntax for all the HTML Tags used often." /> */

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "Description" + Convert.ToChar(34) + " content=" + Convert.ToChar(34)
            + "HTML Tutorial and an online reference portal for people "
            + "ranging from beginers to experts.  Interactive HTML is the first of a kind to make it an easy learning experience. "
            + "We provide all the basic HTML Concepts and have given the syntax for all the HTML Tags used often."
            + Convert.ToChar(34) + " />";

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "publisher" + Convert.ToChar(34) + " content=" + Convert.ToChar(34) + "Easy Solutions" + Convert.ToChar(34) + " />";

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "googlebot" + Convert.ToChar(34) + " content=" + Convert.ToChar(34) + "ALL" + Convert.ToChar(34) + " />";

        strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "author" + Convert.ToChar(34) + " content=" + Convert.ToChar(34) + "JP" + Convert.ToChar(34) + " />";

        //strIneractiveSQLMenu += "\n\t<meta name=" + Convert.ToChar(34) + "alexaVerifyID" + Convert.ToChar(34) + " content=" + Convert.ToChar(34) + "G_UO85JFHCVSjfIWDv-bOKJWM0c" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t<link rel=" + Convert.ToChar(34) + "shortcut icon" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + "http://www.fundasmadeeasy.com/FundaBanner/faviFME2.ico" + Convert.ToChar(34) + " />";

        /***** GoggleAnalysticsScript ****/
        strIneractiveSQLMenu += "\n" + GoggleAnalysticsScript();

        return strIneractiveSQLMenu;
    }

    public string GoggleAnalysticsScript()
    {

        //<script>
        //  (function(i,s,o,g,r,a,m){i['GoogleAnalyticsObject']=r;i[r]=i[r]||function(){
        //  (i[r].q=i[r].q||[]).push(arguments)},i[r].l=1*new Date();a=s.createElement(o),
        //  m=s.getElementsByTagName(o)[0];a.async=1;a.src=g;m.parentNode.insertBefore(a,m)
        //  })(window,document,'script','//www.google-analytics.com/analytics.js','ga');

        //  ga('create', 'UA-47830244-1', 'fundasmadeeasy.com');
        //  ga('send', 'pageview');

        //</script>

        string strGoogleAnalyticsCode =
            "\n <script> " +
            "\n  (function(i,s,o,g,r,a,m){i['GoogleAnalyticsObject']=r;i[r]=i[r]||function(){ " +
            "\n  (i[r].q=i[r].q||[]).push(arguments)},i[r].l=1*new Date();a=s.createElement(o), " +
            "\n  m=s.getElementsByTagName(o)[0];a.async=1;a.src=g;m.parentNode.insertBefore(a,m) " +
            "\n  })(window,document,'script','//www.google-analytics.com/analytics.js','ga'); " +

            "\n  ga('create', 'UA-47830244-1', 'fundasmadeeasy.com'); " +
            "\n  ga('send', 'pageview'); " +

            "\n </script> ";

        return strGoogleAnalyticsCode;
    }

    //Left Menu of SQL Tutorial
    public string GetHTMLTutorialLeftMenu(string strWebPage)
    {
        string strLeftMenu = "";
        //if (strSQLLevel.ToString().ToLower() == "basic")
        //{

        //HTML Tutorial
        string[,] arrLeftMenu = new String[,]
            {
                {"HTML HOME", "HTMLHome.aspx"},      
                {"HTML Introduction", "HTMLIntroduction.aspx"},
                {"HTML Basic Tags", "HTMLBasics.aspx"},                                            
                {"HTML Attributes", "HTMLAttributes.aspx"},
                {"HTML Formatting", "HTMLFormatting.aspx"},
                {"HTML Images", "HTMLImages.aspx"},
                {"HTML Comments", "HTMLComment.aspx"},
                {"HTML Fonts", "HTMLFonts.aspx"},
                {"HTML Head", "HTMLHeadTag.aspx"},
                {"HTML CSS", "HTMLCSSTag.aspx"},
                {"HTML Links", "HTMLAnchorTag.aspx"},
                {"HTML Tables", "HTMLTableTag.aspx"},
                {"HTML List", "HTMLLists.aspx"},     
                {"HTML Iframe", "HTMLIframe.aspx"},  
                {"HTML Forms", "HTMLForms.aspx"},     
                {"HTML Layouts", "HTMLLayouts.aspx"},
                {"HTML Colors", "HTMLFundaColors.aspx"},
                {"HTML Named Colors", "HTMLFundaColorNames.aspx"},
                {"HTML Javascript", "HTMLJavascript.aspx"},
                {"HTML Entities", "HTMLEntities.aspx"},          
                /*{"HTML URL Encode", "HTMLURLEncode.aspx"},  */ 
                /*{"HTML XHTML", ".aspx"}, */
                {"What After HTML", "WhatAfterHTML.aspx"}

            };

        //HTML5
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
                                        "<span class=" + Convert.ToChar(34) + "leftheader" + Convert.ToChar(34) + "> HTML Tutorial</span></h2>\n";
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