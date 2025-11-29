using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for clsSQLFundasMenu
/// </summary>
public class clsSQLFundasMenu
{
	public clsSQLFundasMenu()
	{
		//
		// TODO: Add constructor logic here
		//
	}

    //string strFullPath = "http://www.FundasMadeEasy.com/SQLInteractiveFundas/";
    string strFullPath = "http://localhost/FundasMadeEasy%20%20-%20Tutorial/SQLInteractiveFundas/";

    //string strADPath = "http://www.FundasMadeEasy.com/AD Images123/";
    //string strADPath = "http://localhost/FundasMadeEasy%20%20-%20Tutorial/AD Images123/";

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
            + "SQL Tutorial and an online reference portal for people ranging from beginners to experts. "
            + " Interactive SQL is the first of the many current technologies to be provided as a free tool "
            + " for IT Professionals. Covers from basics to advanced concepts of SQL Syntax, "
            + " SELECT, INSERT, DELETE, UPDATE, DROP, TRUNCATE, DISTINCT, ORDER BY, GROUP BY, WHERE clauses."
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

    //Left Menu of Interactive SQL
    public string GetSQLInteractiveMenu(string strSQLLevel, string strWebPage)
    {
        string strIneractiveSQLMenu = "";
        if( strSQLLevel.ToString().ToLower() == "basic")
        {
            //string strIneractiveSQLMenu = "<div id='block1'>\n" +
            //     "<a href='LearnerDashBoard.aspx'><b>SQL Select</b></a>" +
            //     "<a href='DistinctKeywordSQL.aspx'>SQL Distinct</a>" +
            //     "<a href='OrderByKeywordSQL.aspx'>SQL OrderBy</a>" +
            //     "<a href='SQLTopClause.aspx'>SQL Top</a>" +
            //      " </div>";

            string[,] arrLeftMenu = new String[,]
            {
                {"SQL Select", "LearnerDashBoard.aspx"},      
                {"SQL Distinct", "DistinctKeywordSQL.aspx"},
                {"SQL OrderBy", "OrderByKeywordSQL.aspx"},
                {"SQL Top", "SQLTopClause.aspx"},
                {"SQL Like", "LikeKeywordSQL.aspx"},
                {"SQL WildCard", "WildCardUsageSQL.aspx"},
                {"SQL In", "INOperatorUsageSQL.aspx"},
                {"SQL Alias", "AliasUsageSQL.aspx"},
                {"SQL Between", "BetweenUsageSQL.aspx"},                
                {"SQL Nulls", "NullUsageSQL.aspx"},
                {"SQL ISNULL", "ISNULLUsageInSQL.aspx"},
                {"SQL COALESCE", "COALESCEUsageSQL.aspx"},
                {"SQL AVG()", "AVGUsageSQL.aspx"},
                {"SQL COUNT()", "COUNTUsageSQL.aspx"},
                {"SQL MAX()", "MAXUsageSQL.aspx"},
                {"SQL Min()", "MINUsageSQL.aspx"},
                {"SQL SUM()", "SUMUsageSQL.aspx"},
                {"SQL UPPER()", "UPPERUsageSQL.aspx"},
                {"SQL LOWER()", "LOWERUsageSQL.aspx"},
                {"SQL SUBSTRING()", "SUBSTRINGUsageSQL.aspx"},                
                {"SQL LEN()", "LENUsageSQL.aspx"},
                {"SQL ROUND()", "ROUNDUsageSQL.aspx"},
                {"SQL RAND()", "RANDUsageSQL.aspx"}
            };

            strIneractiveSQLMenu = "\t<div id=" + Convert.ToChar(34) + "block1" + Convert.ToChar(34) + " class=" + Convert.ToChar(34) + "practise" + Convert.ToChar(34) + ">\n";
            for(int i = 0; i < (arrLeftMenu.Length/2); i++)
            {   
                if (arrLeftMenu[i, 1].ToString().ToLower() == strWebPage.ToString().ToLower()) //Make it Bold
                    strIneractiveSQLMenu += "\t\t\t<div >" +
                        "<a href=" + Convert.ToChar(34) + strFullPath + arrLeftMenu[i, 1] + Convert.ToChar(34) + 
                        "style=" + Convert.ToChar(34) + "font-weight:bold;background-color: #175D94;color: #fff;" + Convert.ToChar(34) + 
                        ">-&nbsp;" + arrLeftMenu[i, 0] + "</a></div>\n";
                else /*style=" + Convert.ToChar(34) + "font-size:14px;" + Convert.ToChar(34) + "*/
                    strIneractiveSQLMenu += "\t\t\t<div >" +
                        "<a href=" + Convert.ToChar(34) + strFullPath + arrLeftMenu[i, 1] + Convert.ToChar(34) + ">-&nbsp;" + arrLeftMenu[i, 0] + "</a></div>\n";
            }

            strIneractiveSQLMenu = strIneractiveSQLMenu + "\t\t </div>\n" ;

            

        }
        else if( strSQLLevel.ToString().ToLower() == "medium")
        {
            //<div id="block2">
            //    <a href=http://www.google.com>SQL 5</a>  
            //    <a href=http://www.google.com>SQL 6</a>
            //    <a href=http://www.google.com>SQL 7</a>   
            //    <a href=http://www.google.com>SQL 8</a>      
            //</div>

            string[,] arrLeftMenu = new String[,]
            {
                {"SQL Joins", "JOINSUsageSQL.aspx"},      
                {"SQL InnerJoin", "INNERJOINUsageSQL.aspx"},
                {"SQL Left Join", "LEFTJOINUsageSQL.aspx"},
                {"SQL Right Join", "RIGHTJOINUsageSQL.aspx"},
                {"SQL Full Join", "FULLJOINUsageSQL.aspx"},
                {"SQL Union", "UNIONUsageSQL.aspx"},
                {"SQL Group BY", "GROUPBYUsageSQL.aspx"},
                {"SQL Having", "HAVINGClauseUsageSQL.aspx"}
                
            };

            strIneractiveSQLMenu = "\t<div id=" + Convert.ToChar(34) + "block2" + Convert.ToChar(34) + " class=" + Convert.ToChar(34) + "practise" + Convert.ToChar(34) + ">\n";
            for (int i = 0; i < (arrLeftMenu.Length / 2); i++)
            {
                if (arrLeftMenu[i, 1].ToString().ToLower() == strWebPage.ToString().ToLower()) //Make it Bold
                    strIneractiveSQLMenu += "\t\t\t<div >" +                        
                        "<a href=" + Convert.ToChar(34) + strFullPath + arrLeftMenu[i, 1] + Convert.ToChar(34) + 
                        "style=" + Convert.ToChar(34) + "font-weight:bold;background-color: #175D94;color: #fff;" + Convert.ToChar(34) + 
                        ">-&nbsp;" + arrLeftMenu[i, 0] + "</a></div>\n";
                else /*style=" + Convert.ToChar(34) + "font-size:14px;" + Convert.ToChar(34) + "*/
                    strIneractiveSQLMenu += "\t\t\t<div >" +
                        "<a href=" + Convert.ToChar(34) + strFullPath + arrLeftMenu[i, 1] + Convert.ToChar(34) + ">-&nbsp;" + arrLeftMenu[i, 0] + "</a></div>\n";
            }

            strIneractiveSQLMenu = strIneractiveSQLMenu + "\t\t </div>\n";

        }
        else if( strSQLLevel.ToString().ToLower() == "advanced")
        {
            //<div id=block3>
            //    <a href=http://www.google.com>SQL 9</a>
            //    <a href=http://www.google.com>SQL 10</a>   
            //    <a href=http://www.google.com>SQL 11</a> 
            //    <a href=http://www.google.com>SQL 12</a> 
            //</div> 
            
            string[,] arrLeftMenu = new String[,]
            {
                {"SQL Practice", "ADSQL_PracticeSimpleSQL.aspx"},
                {"SQL JOIN 2 Tables A", "ADSQL_JOIN2TblUsingProducts.aspx"},
                {"SQL JOIN 2 Tables B", "ADSQL_JOIN2TblUsingEmployee.aspx"},
                {"SQL JOIN 3 Tables A", "ADSQL_JOIN3TblUsage.aspx"},
                {"SQL JOIN 3 Tables B", "ADSQL_JOIN3TablesUsingOrderDt.aspx"},
                {"JOIN & Aggregate A", "ADSQL_JOINAndAggregate.aspx"},
                {"JOIN & Aggregate B", "ADSQL_JOINAndAggregate2.aspx"},
                {"SQL Subquery A", "ADSQL_SUBQUERYUsage.aspx"}, //ADSQL_SimpleSubqueryUsingEmployee.aspx
                {"SQL Subquery B", "ADSQL_SimpleSubqueryUsingProduct.aspx"},
                {"SQL Subquery C", "ADSQL_SubqueryUsingEmpAndDesig.aspx"},
                /*{"SQL Subquery", "ADSQL_SUBQUERYUsage.aspx"},*/
                {"SQL Aggregate A", "ADSQL_SubqueryAndAggregate.aspx"},
                {"SQL Aggregate B", "ADSQL_SubQuery_Products.aspx"},
                {"Second Max Value", "GetSecondMAXvalueSQL.aspx"},
                {"Third Max Value", "ADSQL_GetThirdMaxValue.aspx"},
                {"SELF JOIN Example 1", "ADSQL_SELFJoinUsage.aspx"},
                {"SELF JOIN Example 2", "ADSQL_SelfJoinUsingSubquery.aspx"},
                {"Find Duplicate", "ADSQL_FindDuplicate.aspx"},                
                {"CASE Statement A", "ADSQL_CASEStatement.aspx"},
                {"CASE Statement B", "ADSQL_SubQuery_ProdDeliveryStat.aspx"},
                /*{"SQL Query2", "ADSQL_SubQuery_Products.aspx"},*/
                {"Complex Query1", "ADSQL_CountryBasedPercentage.aspx"},/*,
                {"SQL Query3", "#"},
                {"SQL Query4", "#"},                
                {"SQL Query5", "#"}, */
            };

            strIneractiveSQLMenu = "\t<div id=" + Convert.ToChar(34) + "block3" + Convert.ToChar(34) + " class=" + Convert.ToChar(34) + "practise" + Convert.ToChar(34) + ">\n";
            for (int i = 0; i < (arrLeftMenu.Length / 2); i++)
            {
                if (arrLeftMenu[i, 1].ToString().ToLower() == strWebPage.ToString().ToLower()) //Make it Bold
                    strIneractiveSQLMenu += "\t\t\t<div >" +
                        "<a href=" + Convert.ToChar(34) + strFullPath + arrLeftMenu[i, 1] + Convert.ToChar(34) + 
                        " style=" + Convert.ToChar(34) + "font-weight:bold;background-color: #175D94;color: #fff;" + Convert.ToChar(34) + 
                        ">-&nbsp;" + arrLeftMenu[i, 0] + "</a></div>\n";
                else /*style=" + Convert.ToChar(34) + "font-size:14px;" + Convert.ToChar(34) + "*/
                    strIneractiveSQLMenu += "\t\t\t<div >" +
                        "<a href=" + Convert.ToChar(34) + strFullPath + arrLeftMenu[i, 1] + Convert.ToChar(34) + ">-&nbsp;" + arrLeftMenu[i, 0] + "</a></div>\n";
            }

            strIneractiveSQLMenu = strIneractiveSQLMenu + "\t\t </div>\n";

        }

        return strIneractiveSQLMenu;
    }

    public string SQLInteractiveWelcome(string strLearnerEmailID)
    {
        //<div style="height:25px;width:1100px;background-color: #D4D4CA;">
        //<div id="welcome" >
        //    <table>
        //        <tr>
        //            <td><b>Welcome: </b></td>
        //            <td><asp:Label ID="lblWelcomeName" runat="server" Text=""></asp:Label></td>
                
        //            <td><a href="LogOut.aspx"><b> Log Out <b></a></td>
        //            <td>&nbsp;</td>
        //        </tr>
        //    </table>
        //</div>
        //</div> 


        //string strIneractiveSQLMenu = "\n\t<!-- Welcome Message -->";

        //strIneractiveSQLMenu += "\n\t<div style=" + Convert.ToChar(34) + "height:25px;width:1100px;background-color: #D4D4CA;" + Convert.ToChar(34) + ">";
        //strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "welcome" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t<table>";
        //strIneractiveSQLMenu += "\n\t\t\t<tr>";
        //strIneractiveSQLMenu += "\n\t\t\t\t<td><b>Welcome: </b></td>";

        //clsSQLInteractive objSQLInteractive = new clsSQLInteractive();
        //objSQLInteractive.OpenDBConnection("FundMadeEasyData");
        //string strFirstName = objSQLInteractive.GetWelcomeName(strLearnerEmailID);
        //objSQLInteractive.DisposeObjects(); objSQLInteractive = null; 

        //strIneractiveSQLMenu += "\n\t\t\t\t<td><b><font color=" + Convert.ToChar(34) + "red" + Convert.ToChar(34) + ">" + strFirstName + "</font></b></td>";
        //strIneractiveSQLMenu += "\n\t\t\t\t<td>&nbsp;|&nbsp;</td>";
        //strIneractiveSQLMenu += "\n\t\t\t\t<td><a href=" + Convert.ToChar(34) + "LogOut.aspx" + Convert.ToChar(34) + "><b> Log Out <b></a></td>";
        //strIneractiveSQLMenu += "\n\t\t\t\t<td>&nbsp;</td>";

        //strIneractiveSQLMenu += "\n\t\t\t</tr>";
        //strIneractiveSQLMenu += "\n\t\t</table>";

        //strIneractiveSQLMenu += "\n\t\t</div>";
        //strIneractiveSQLMenu += "\n\t</div>";


        //<div id="welcome">
        //<table>
        //<tr>
        //<td>Welcome:</td><td> Mr. Rajan Sahai </td>
        //</tr>
        //<tr>
        //<td><a href="http://www.fundasmadeeasy.com/logout.aspx"><b> Log Out <b></a></td><td></td>
        //</tr>
        //</table>
        //</div>
        //</div>
        
        string strIneractiveSQLMenu = "\n\t<!-- Welcome Message -->";

        strIneractiveSQLMenu += "\n\t<div style=" + Convert.ToChar(34) + "height:25px;width:1100px;background-color:#D4D4CA;" + Convert.ToChar(34) + ">";
        strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "welcomeLeft" + Convert.ToChar(34) + ">&nbsp;</div>";

        strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "welcome" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t<table>";
        strIneractiveSQLMenu += "\n\t\t\t<tr>";
        strIneractiveSQLMenu += "\n\t\t\t\t<td><b>Welcome: </b></td>";

        clsSQLInteractive objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundMadeEasyData");
        string strFirstName = objSQLInteractive.GetWelcomeName(strLearnerEmailID);
        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;

        strIneractiveSQLMenu += "\n\t\t\t\t<td><b><font color=" + Convert.ToChar(34) + "red" + Convert.ToChar(34) + ">" + strFirstName + "</font></b></td>";
        //strIneractiveSQLMenu += "\n\t\t\t\t</tr><tr><td>&nbsp;&nbsp;</td>";
        strIneractiveSQLMenu += "\n\t\t\t\t<td>&nbsp;|&nbsp;</td>";
        strIneractiveSQLMenu += "\n\t\t\t\t<td><a href=" + Convert.ToChar(34) + "LogOut.aspx" + Convert.ToChar(34) + "><b> Log Out <b></a></td>";
        strIneractiveSQLMenu += "\n\t\t\t\t<td>&nbsp;</td>";

        strIneractiveSQLMenu += "\n\t\t\t</tr>";
        strIneractiveSQLMenu += "\n\t\t</table>";

        strIneractiveSQLMenu += "\n\t\t</div>";
        strIneractiveSQLMenu += "\n\t</div>";        

        return strIneractiveSQLMenu;

    }

    //Common Top Menu
    public string GetTopMenu()
    {
       //<div id="topbar" align="left">
       //<div id=topTutorial align="left" >
       //     <a class=topbar href=http://www.fundasmadeeasy.com/index.html target=_top>HOME </a>
       //     <a class=topbar href=http://www.fundasmadeeasy.com/index.html target=_top>HTML </a>
       //     <a class=topbar href=http://www.fundasmadeeasy.com/css/index.html target=_top>CSS </a>
       //     <a class=topbar href=http://www.fundasmadeeasy.com/js/index.html target=_top>JAVASCRIPT </a>
       //     <a class=topbar href=http://www.fundasmadeeasy.com/jquery/index.html target=_top>JQUERY </a>	
       //     <a class=topbar href=http://www.fundasmadeeasy.com/xml/index.html target=_top>XML </a>
       //     <a class=topbar href=http://www.fundasmadeeasy.com/aspnet/index.html target=_top>ASP.NET </a>
       //     <a class=topbar href=http://www.fundasmadeeasy.com/php/index.html target=_top>PHP </a>
       //     <a class=topbar href=http://www.fundasmadeeasy.com/sql/index.html target=_top>SQL </a>	
       //     <a class=topbar href=http://www.fundasmadeeasy.com/sitemap/index.html target=_top>MORE...</a>
       // </div>
       // <div id=topAboutUs>
       //     <a class=topbar href=http://www.fundasmadeeasy.com/about/index.html target=_top>ABOUT US</a> |	
       //     <a class=topbar href=http://www.fundasmadeeasy.com/forum/index.html target=_blank>CONTACT US</a>
       // </div>
       //</div>

        string[,] arrLeftMenu1 = new String[,]
            {
                {"HOME", "Default.aspx"},   
                {"HTML", "Funda_html/HTMLHome.aspx"},                
                //{"CSS", "Funda_CSS/CSSHome.aspx"},
                //{"Javascript", "Funda_Javascript/JavascriptHome.aspx"},
                {"SQL..", "Default.aspx"}/*,
                {"JAVASCRIPT", "SQLTopClause.aspx"},
                {"JQUERY", "index.html"},      
                {"ASP.NET", "index.html"},
                {"PHP", "index.html"},
                {"SQL", "../SQLInteractiveFundas/SQLExampleInsert.aspx"},
                {"MORE...", "SQLTopClause.aspx"}*/
            };

        string strIneractiveSQLMenu = "\n\t<!-- Top Bar after the Banner -->";

        strIneractiveSQLMenu += "\n\t<div id=" + Convert.ToChar(34) + "topbar" + Convert.ToChar(34) +
            " align=" + Convert.ToChar(34) + "Left" + Convert.ToChar(34) + ">";
        strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "topTutorial" + Convert.ToChar(34) + 
            " align=" + Convert.ToChar(34) + "Left" + Convert.ToChar(34) + ">";

        //string strFullPath2 = "http://www.FundasMadeEasy.com/";
        string strFullPath2 = "http://localhost/FundasMadeEasy%20%20-%20Tutorial/";

        for (int i = 0; i < (arrLeftMenu1.Length / 2); i++)
        {
            //if (arrLeftMenu[i, 1].ToString().ToLower() == strWebPage.ToString().ToLower()) //Make it Bold
            //    strIneractiveSQLMenu += "\t\t\t<a href=" + Convert.ToChar(34) + arrLeftMenu[i, 1] + Convert.ToChar(34) + "><b>" + arrLeftMenu[i, 0] + "</b></a>\n";
            //else
            strIneractiveSQLMenu += "\n\t\t\t<a class=" + Convert.ToChar(34) + "topbar" + Convert.ToChar(34) +
                " href="+ Convert.ToChar(34)  + strFullPath2 + arrLeftMenu1[i, 1] + Convert.ToChar(34) +
                " Targets=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">" + arrLeftMenu1[i, 0] + "</a>";
        }

        strIneractiveSQLMenu +=  "\n\t\t </div>";

        //strFullPath2 = "http://www.FundasMadeEasy.com/AboutUs/";
        strFullPath2 = "http://localhost/FundasMadeEasy%20%20-%20Tutorial/AboutUs/";

        string[,] arrLeftMenu2 = new String[,]
            {
                {"ABOUT US", "AboutUs.aspx"},      
                {"CONTACT", "ContactUs.aspx"}
            };

        strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "topAboutUs" + Convert.ToChar(34) +
            " align=" + Convert.ToChar(34) + "Left" + Convert.ToChar(34) + ">";
        for (int i = 0; i < (arrLeftMenu2.Length / 2); i++)
        {
            //if (arrLeftMenu[i, 1].ToString().ToLower() == strWebPage.ToString().ToLower()) //Make it Bold
            //    strIneractiveSQLMenu += "\t\t\t<a href=" + Convert.ToChar(34) + arrLeftMenu[i, 1] + Convert.ToChar(34) + "><b>" + arrLeftMenu[i, 0] + "</b></a>\n";
            //else
            strIneractiveSQLMenu += "\n\t\t\t<a class=" + Convert.ToChar(34) + "topbar" + Convert.ToChar(34) +
                " href=" + Convert.ToChar(34) + strFullPath2 + arrLeftMenu2[i, 1] + Convert.ToChar(34) +
                " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">" + arrLeftMenu2[i, 0] + "</a> |";
        }

        strIneractiveSQLMenu = strIneractiveSQLMenu.Substring(0, strIneractiveSQLMenu.Length - 1); //Remove the last pipe

        strIneractiveSQLMenu = strIneractiveSQLMenu + "\n\t\t </div>";
        strIneractiveSQLMenu = strIneractiveSQLMenu + "\n\t </div>";

        return strIneractiveSQLMenu;

    }

    //Left Menu of SQL Tutorial
    public string GetSQLTutorialLeftMenu(string strSQLLevel, string strWebPage)
    {
        string strIneractiveSQLMenu = "";
        if (strSQLLevel.ToString().ToLower() == "basic")
        {

            string[,] arrLeftMenu = new String[,]
            {
                /*{"SQL HOME", "SQLExampleInsert.aspx"},      
                {"SQL Intro", "SQLSelectInto.aspx"},
                {"SQL Syntax", "SQLExampleInsert.aspx"},*/
                {"SQL Select", "SQLSelect.aspx"},
                {"SQL Insert", "SQLInsert.aspx"},      
                {"SQL Update", "SQLUpdate.aspx"},
                {"SQL Delete", "SQLDelete.aspx"},
                {"SQL Distinct", "SQLDistinct.aspx"},      
                {"SQL Where", "SQLWhere.aspx"},
                {"SQL And &amp; Or", "SQLANDOR.aspx"},
                {"SQL Order By", "SQLOrderBy.aspx"},
                {"SQL Data Types", "SQLDatatypes.aspx"},
                {"&nbsp;", "&nbsp;"},

                {"SQL Cross Join", "SQLJoins.aspx"},
                {"SQL Inner Join", "SQLInnerJoin.aspx"},
                {"SQL Left Join", "SQLLeftJoin.aspx"},      
                {"SQL Right Join", "SQLRightJoin.aspx"},
                {"SQL Full Join", "SQLFullJoin.aspx"},
                {"SQL Self Join", "SQLSelfJoin.aspx"},
                {"SQL Union", "SQLUnion.aspx"},                
                {"SQL Top", "SQLTop.aspx"},      
                {"SQL Like", "SQLLike.aspx"},
                {"SQL Wildcards", "SQLWildCard.aspx"},
                {"SQL In", "SQLIn.aspx"},
                {"SQL Between", "SQLBetween.aspx"},      
                {"SQL Alias", "SQLAlias.aspx"},

                {"SQL Select Into", "SQLSelectInto.aspx"},     
                {"SQL Create Table", "SQLCreateTable.aspx"},
                {"SQL Drop", "SQLDrop.aspx"},      
                {"SQL Alter", "SQLAlter.aspx"},
                {"&nbsp;", "&nbsp;"},

                {"SQL Constraints", "SQLConstraints.aspx"},
                {"SQL Not Null", "SQLNotNullConstraint.aspx"},
                {"SQL Unique", "SQLUniqueConstraint.aspx"},
                {"SQL Primary Key", "SQLPrimaryKeyConstraint.aspx"},      
                {"SQL Foreign Key", "SQLForeignKeyConstraint.aspx"},
                {"SQL Check", "SQLCheckConstraint.aspx"},
                {"SQL Default", "SQLDefaultConstraint.aspx"},
                {"SQL Create Index", "SQLCreateIndex.aspx"},
                {"SQL Identity", "SQLIdentity.aspx"},
                {"SQL Views", "SQLViews.aspx"},
                {"SQL Dates", "SQLDates.aspx"},
                {"SQL Nulls", "SQLNulls.aspx"},      
                {"SQL IsNull()", "SQLIsNull.aspx"},
                {"SQL NullIf()", "SQLNullIf.aspx"},
                {"SQL Create DB", "SQLCreateDB.aspx"}, 
                
            };

            strIneractiveSQLMenu = "\t<h2 class=" + Convert.ToChar(34) +"left" + Convert.ToChar(34) +">" +
                                            "<span class=" + Convert.ToChar(34) + "leftheader" + Convert.ToChar(34) + "> SQL Fundas</span></h2>\n"; //Basic Level
            for (int i = 0; i < (arrLeftMenu.Length / 2); i++)
            {
                if (arrLeftMenu[i, 1].ToString().ToLower() != "&nbsp;")
                {
                    if (arrLeftMenu[i, 1].ToString().ToLower() == strWebPage.ToString().ToLower()) //Make it Bold
                        strIneractiveSQLMenu += "\t\t\t<a href=" + Convert.ToChar(34) + strFullPath + arrLeftMenu[i, 1] + Convert.ToChar(34) +
                                    " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) +
                                    " style=" + Convert.ToChar(34) + "background-color: #175D94;color: #fff;" + Convert.ToChar(34) + "><b>" + arrLeftMenu[i, 0] + "</b></a>\n";
                    else
                        strIneractiveSQLMenu += "\t\t\t<a href=" + Convert.ToChar(34) + strFullPath + arrLeftMenu[i, 1] + Convert.ToChar(34) +
                                    " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">" + arrLeftMenu[i, 0] + "</a>\n";
                }
                else
                    strIneractiveSQLMenu += "\t\t\t" + arrLeftMenu[i, 0] + "\n";
            }

            //strIneractiveSQLMenu = strIneractiveSQLMenu + "\t\t </div>\n";

        }
        else if (strSQLLevel.ToString().ToLower() == "functions")
        {
            //<div id="block2">
            //    <a href=http://www.google.com>SQL 5</a>  
            //    <a href=http://www.google.com>SQL 6</a>
            //    <a href=http://www.google.com>SQL 7</a>   
            //    <a href=http://www.google.com>SQL 8</a>      
            //</div>

            string[,] arrLeftMenu = new String[,]
            {
                {"SQL Functions", "SQLFunction.aspx"},
                {"SQL Count()", "SQLCOUNTFunction.aspx"},
                {"SQL Sum()", "SQLSUMFunction.aspx"},
                {"SQL Min()", "SQLMINFunction.aspx"},
                {"SQL Max()", "SQLMAXFunction.aspx"},      
                {"SQL Len()", "SQLLENFunction.aspx"},
                {"SQL Round()", "SQLROUNDFunction.aspx"},      
                {"SQL Upper()", "SQLUPPERFunction.aspx"},
                {"SQL Lower()", "SQLLOWERFunction.aspx"},

                {"SQL Avg()", "SQLAVGFunction.aspx"},  
                {"SQL Group By", "SQLGROUPBYFunction.aspx"},
                {"SQL Having", "SQLHAVINGClause.aspx"},      
                {"SQL PatIndex()", "SQLPatIndex.aspx"},    
                {"SQL Substring()", "SQLSubstring.aspx"},    
                {"SQL Sqrt()", "SQLSQRTFunction.aspx"},
                {"SQL Rand()", "SQLRANDFunction.aspx"},
                {"SQL Concat()", "SQLCONCATFunction.aspx"} /*,
                
                  
                {"SQL getdate()", "SQLGETDATEFunction.aspx"}, 
                {"SQL dateadd()", "SQLDATEADDFunction.aspx"},
                {"SQL datediff()", "SQLDATEDIFFFunction.aspx"},
                {"SQL datepart()", "SQLDATEPARTFunction.aspx"} */
            };
            
            strIneractiveSQLMenu = "\n\t<br>\n\t\t<h2 class=" + Convert.ToChar(34) + "left" + Convert.ToChar(34) + ">" +
                                            "<span class=" + Convert.ToChar(34) + "leftheader" + Convert.ToChar(34) + ">SQL Functions</span></h2>\n";
            for (int i = 0; i < (arrLeftMenu.Length / 2); i++)
            {
                if (arrLeftMenu[i, 1].ToString().ToLower() != "&nbsp;")
                {
                    if (arrLeftMenu[i, 1].ToString().ToLower() == strWebPage.ToString().ToLower()) //Make it Bold
                        strIneractiveSQLMenu += "\t\t\t<a href=" + Convert.ToChar(34) + strFullPath  + arrLeftMenu[i, 1] + Convert.ToChar(34) +
                                    " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) +
                                    " style=" + Convert.ToChar(34) + "background-color: #175D94;color: #fff;" + Convert.ToChar(34) + "><b>" + arrLeftMenu[i, 0] + "</b></a>\n";
                    else
                        strIneractiveSQLMenu += "\t\t\t<a href=" + Convert.ToChar(34) + strFullPath + arrLeftMenu[i, 1] + Convert.ToChar(34) +
                                    " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">" + arrLeftMenu[i, 0] + "</a>\n";
                }
                else
                    strIneractiveSQLMenu += "\t\t\t" + arrLeftMenu[i, 0] + "\n";
            }

            //strIneractiveSQLMenu = strIneractiveSQLMenu + "\t\t </div>\n";

        }
        else if (strSQLLevel.ToString().ToLower() == "advanced")
        {
            //<div id=block3>
            //    <a href=http://www.google.com>SQL 9</a>
            //    <a href=http://www.google.com>SQL 10</a>   
            //    <a href=http://www.google.com>SQL 11</a> 
            //    <a href=http://www.google.com>SQL 12</a> 
            //</div>

            string[,] arrLeftMenu = new String[,]
            {
                /*
                {"SQL Top", "SQLTop.aspx"},      
                {"SQL Like", "SQLLike.aspx"},
                {"SQL Wildcards", "SQLWildCard.aspx"},
                {"SQL In", "SQLIn.aspx"},
                {"SQL Between", "SQLBetween.aspx"},      
                {"SQL Alias", "SQLAlias.aspx"},
                {"SQL Cross Join", "SQLJoins.aspx"},
                {"SQL Inner Join", "SQLInnerJoin.aspx"},
                {"SQL Left Join", "SQLLeftJoin.aspx"},      
                {"SQL Right Join", "SQLRightJoin.aspx"},
                {"SQL Full Join", "SQLFullJoin.aspx"},
                {"SQL Self Join", "#"},
                {"SQL Union", "SQLUnion.aspx"},
                {"SQL Select Into", "SQLSelectInto.aspx"},
                {"SQL Create DB", "SQLCreateDB.aspx"},      
                {"SQL Create Table", "SQLCreateTable.aspx"},
                {"SQL Constraints", "SQLConstraints.aspx"},
                {"SQL Not Null", "SQLNotNullConstraint.aspx"},
                {"SQL Unique", "SQLUniqueConstraint.aspx"},
                {"SQL Primary Key", "SQLPrimaryKeyConstraint.aspx"},      
                {"SQL Foreign Key", "SQLForeignKeyConstraint.aspx"},
                {"SQL Check", "SQLCheckConstraint.aspx"},
                {"SQL Default", "SQLDefaultConstraint.aspx"},
                {"SQL Create Index", "SQLCreateIndex.aspx"},
                {"SQL Drop", "SQLDrop.aspx"},      
                {"SQL Alter", "SQLAlter.aspx"},
                {"SQL Increment", "SQLIncrement.aspx"},
                {"SQL Views", ""},
                {"SQL Dates", ""},
                {"SQL Nulls", ""},      
                {"SQL isnull()", ""},
                {"SQL Data Types", ""} */
            };

            strIneractiveSQLMenu = "\n\t<br>\n\t\t<h2 class=" + Convert.ToChar(34) + "left" + Convert.ToChar(34) + ">" +
                                            "<span class=" + Convert.ToChar(34) + "leftheader" + Convert.ToChar(34) + ">Advanced Level </span></h2>\n";
            for (int i = 0; i < (arrLeftMenu.Length / 2); i++)
            {
                if (arrLeftMenu[i, 1].ToString().ToLower() == strWebPage.ToString().ToLower()) //Make it Bold
                    strIneractiveSQLMenu += "\t\t\t<a href="+ Convert.ToChar(34) + strFullPath   + arrLeftMenu[i, 1] + Convert.ToChar(34) +
                                " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + "><b>" + arrLeftMenu[i, 0] + "</b></a>\n";
                else
                    strIneractiveSQLMenu += "\t\t\t<a href=" + Convert.ToChar(34) + strFullPath + arrLeftMenu[i, 1] + Convert.ToChar(34) +
                                " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">" + arrLeftMenu[i, 0] + "</a>\n";
            }

            //strIneractiveSQLMenu = strIneractiveSQLMenu + "\t\t </div>\n";

        }

        return strIneractiveSQLMenu;
    }

    public string SQLTutorialLeftMenu(string strWebPage)
    {
        string strLeftMenu = GetSQLTutorialLeftMenu("Basic", strWebPage);

        //strLeftMenu += GetSQLTutorialLeftMenu("advanced", strWebPage);

        strLeftMenu += GetSQLTutorialLeftMenu("functions", strWebPage);

        return strLeftMenu;
    }

    public string SQLSimpleInterativeMenus(string strWebPage, string strFolder)
    {
        string strIneractiveSQLMenu = "";
        

        string[,] arrLeftMenu = new String[,]
        {
            {"For Insert SQL", "SQLExampleInsert.aspx"},      
            {"For Update SQL", "SQLExampleUpdate.aspx"},
            {"For Select SQL", "SQLExampleSelect.aspx"},
            {"For Delete SQL", "SQLExampleDelete.aspx"}
            //{"Programmer Level <br />SQL Demo", "SQLInteractiveFundas/LoginTutorial.aspx"}                  
        };

        

        strIneractiveSQLMenu = "\t<h2 class=" + Convert.ToChar(34) + "left" + Convert.ToChar(34) + ">" +
                                        "<span class=" + Convert.ToChar(34) + "leftheader" + Convert.ToChar(34) + "><b>Interactive SQL</span></b></h2>\n";
        for (int i = 0; i < (arrLeftMenu.Length / 2); i++)
        {
            if (arrLeftMenu[i, 1].ToString().ToLower() == strWebPage.ToString().ToLower()) //Make it Bold
                strIneractiveSQLMenu += "\t\t\t<a href=" + Convert.ToChar(34) + strFullPath  + strFolder + arrLeftMenu[i, 1] + Convert.ToChar(34) +
                            " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) +
                            " style=" + Convert.ToChar(34) + "background-color: #175D94;color: #fff;" + Convert.ToChar(34) + "><b>" + arrLeftMenu[i, 0] + "</b></a>\n";
            else
                strIneractiveSQLMenu += "\t\t\t<a href=" + Convert.ToChar(34) + strFullPath + strFolder + arrLeftMenu[i, 1] + Convert.ToChar(34) +
                            " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">" + arrLeftMenu[i, 0] + "</a>\n";

        }

        //strIneractiveSQLMenu += "<br />";

        //"LoginTutorial.aspx"
        if ( strFolder == "")
            if (strWebPage.ToString().ToLower() == "logintutorial.aspx")
                strIneractiveSQLMenu += "\t\t\t<a href=" + Convert.ToChar(34) + strFullPath + "ADSQL_PracticeSimpleSQL.aspx" + Convert.ToChar(34) +
                                " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">" + "Learn Programmer <br /> Level SQL" + "</a>\n";
            else
                strIneractiveSQLMenu += "\t\t\t<a href=" + Convert.ToChar(34) + strFullPath + "ADSQL_PracticeSimpleSQL.aspx" + Convert.ToChar(34) +
                                " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">Learn Programmer <br /> Level SQL" + "</a>\n";
        else
            if (strWebPage.ToString().ToLower() == "logintutorial.aspx")
                strIneractiveSQLMenu += "\t\t\t<a href=" + Convert.ToChar(34) + strFullPath + "SQLInteractiveFundas/LearnerDashBoard.aspx" + Convert.ToChar(34) +
                                " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) +
                                " style=" + Convert.ToChar(34) + "background-color: #175D94;color: #fff;" + Convert.ToChar(34) + "><b>" +"Learn Programmer <br /> Level SQL" + "</b></a>\n";
            else
                strIneractiveSQLMenu += "\t\t\t<a href=" + Convert.ToChar(34) + strFullPath + "SQLInteractiveFundas/LearnerDashBoard.aspx" + Convert.ToChar(34) +
                                " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">" + "Learn Programmer <br /> Level SQL" + "</a>\n";
        
        //strIneractiveSQLMenu += "\t\t\t<a href=" + Convert.ToChar(34) + "SQLInteractiveFundas/LoginTutorial.aspx" + Convert.ToChar(34) +
        //                        " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">" + "Programmer Level <br />SQL Demo" + "</a>\n";
        //strIneractiveSQLMenu = strIneractiveSQLMenu + "\t\t </div>\n";

        return strIneractiveSQLMenu + "<br>";
    }

    public string TopMiddle3ADs()
    {
        //<!-- TopLeftBox -->
        //    <div id=topLeftAD id=div-gpt-ad-1357907445241-0>
        //        <img src=../AD Images/AD-TopLeft.jpg" style="border:0;margin-top:5px; >
        //    </div>
        //    <!-- TopMiddleAD -->
        //    <div id=mainTopMiddleAD>
        //        <div id=div-gpt-ad-1343810007679-2 style=width:728px; height:90px;>
        //            <img src=../AD Images/AD-TopMiddle.jpg" style="border:0;margin-top:5px; >
        //        </div>
        //    </div>
        //    <!-- TopRightBox -->		
        //    <div id=topRightAD>
        //        <div id=rightshare style=height:78px;margin-bottom:0px;>
        //            <img src=../AD Images/AD-TopRight.jpg" style="border:0;margin-top:5px; >

        //        </div> 
        //    </div>

        Random rnd = new Random();
        int intRndNum = rnd.Next(1, 100);

        string strIneractiveSQLMenu = "";

        //TopLeftBox
        //strIneractiveSQLMenu = "\n\t\t<!-- TopLeftBox -->";

        //strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "topLeftAD" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t<a href=" + Convert.ToChar(34) + "http://www.EasySolutionCRM.com" + Convert.ToChar(34) + ">";

        //if (intRndNum <= 50)
        //    strIneractiveSQLMenu += "\n\t\t\t<img src=" + Convert.ToChar(34) + "../FundaBanner/EasyCRMBlue.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 50 && intRndNum <= 100)
        //    strIneractiveSQLMenu += "\n\t\t\t<img src=" + Convert.ToChar(34) + "../FundaBanner/EasyCRMBlueGreen.jpg" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t</a>";

        //strIneractiveSQLMenu += "\n\t\t</div>";

        //TopMiddleAD
        strIneractiveSQLMenu += "\n\t\t<!-- TopMiddleAD -->";

        strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "mainTopMiddleAD" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t\t<div style=" + Convert.ToChar(34) + "width:728px; height:95px;" + Convert.ToChar(34) + ">\n\n";

        //strIneractiveSQLMenu += "\n\t\t\t\t<img border='1' src=" + Convert.ToChar(34) + strADPath + "AD-TopMiddle2.jpg" + Convert.ToChar(34) + " />";

        strIneractiveSQLMenu += "\n <script async src=" + Convert.ToChar(34) + "//pagead2.googlesyndication.com/pagead/js/adsbygoogle.js" + Convert.ToChar(34) + "></script>" +
                "\n <!-- Leaderboard-TopMiddle -->" +
                "\n <ins class=" + Convert.ToChar(34) + "adsbygoogle" + Convert.ToChar(34) +
                "\n\t style=" + Convert.ToChar(34) + "display:inline-block;width:728px;height:90px" + Convert.ToChar(34) +
                "\n\t data-ad-client=" + Convert.ToChar(34) + "ca-pub-3336950394503862" + Convert.ToChar(34) +
                "\n\t data-ad-slot=" + Convert.ToChar(34) + "3682012237" + Convert.ToChar(34) + "></ins>" +
                "\n <script>" +
                "\n (adsbygoogle = window.adsbygoogle || []).push({});" +
                "\n </script>";


        strIneractiveSQLMenu += "\n\n\n\t\t\t</div>";

        strIneractiveSQLMenu += "\n\t\t</div>";

        //TopRightBox
        //strIneractiveSQLMenu += "\n\t\t<!-- TopRightBox -->";

        //strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "topRightAD" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t\t<div style=" + Convert.ToChar(34) + "height:78px;margin-bottom:0px;" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t<a href=" + Convert.ToChar(34) + "http://www.FundasMadeEasy.com/SQLInteractiveFundas/LoginTutorial.aspx" + Convert.ToChar(34) + ">";

        //if (intRndNum <= 25)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "../FundaBanner/SQLGrey.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 25 && intRndNum <= 50)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "../FundaBanner/SQLGreyGreen.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 50 && intRndNum <= 75)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "../FundaBanner/LearnSQLOrange.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 75 && intRndNum <= 100)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "../FundaBanner/LearnSQLOrangeGreen.jpg" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t</a>";

        //strIneractiveSQLMenu += "\n\t\t\t</div>";

        //strIneractiveSQLMenu += "\n\t\t</div>";

        //strIneractiveSQLMenu = "";

        return strIneractiveSQLMenu;
    }

    public string TopMiddle3ADs(string strLearnerID)
    {
        //<!-- TopLeftBox -->
        //    <div id=topLeftAD id=div-gpt-ad-1357907445241-0>
        //        <img src=../AD Images/AD-TopLeft.jpg" style="border:0;margin-top:5px; >
        //    </div>
        //    <!-- TopMiddleAD -->
        //    <div id=mainTopMiddleAD>
        //        <div id=div-gpt-ad-1343810007679-2 style=width:728px; height:90px;>
        //            <img src=../AD Images/AD-TopMiddle.jpg" style="border:0;margin-top:5px; >
        //        </div>
        //    </div>
        //    <!-- TopRightBox -->		
        //    <div id=topRightAD>
        //        <div id=rightshare style=height:78px;margin-bottom:0px;>
        //            <img src=../AD Images/AD-TopRight.jpg" style="border:0;margin-top:5px; >

        //        </div> 
        //    </div>

        //Random rnd = new Random();
        //int intRndNum = rnd.Next(1, 100);

        ////TopLeftBox
        //string strIneractiveSQLMenu = "\n\t\t<!-- TopLeftBox -->";

        //strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "topLeftAD" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t<a href=" + Convert.ToChar(34) + "http://www.EasySolutionCRM.com" + Convert.ToChar(34) + ">";

        //if (intRndNum <= 50)
        //    strIneractiveSQLMenu += "\n\t\t\t<img src=" + Convert.ToChar(34) + "../FundaBanner/EasyCRMBlue.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 50 && intRndNum <= 100)
        //    strIneractiveSQLMenu += "\n\t\t\t<img src=" + Convert.ToChar(34) + "../FundaBanner/EasyCRMBlueGreen.jpg" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t</a>";

        //strIneractiveSQLMenu += "\n\t\t</div>";

        //03-Jan-2015
        /*<script async src="//pagead2.googlesyndication.com/pagead/js/adsbygoogle.js"></script>
        <!-- FMEmainTopMiddleAD -->
        <ins class="adsbygoogle"
             style="display:inline-block;width:728px;height:90px"
             data-ad-client="ca-pub-8927282997247127"
             data-ad-slot="4647261692"></ins>
        <script>
        (adsbygoogle = window.adsbygoogle || []).push({});
        </script>*/

        //TopMiddleAD
        string strIneractiveSQLMenu = "\n\t\t<!-- TopMiddleAD -->";

        strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "mainTopMiddleAD" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n\t\t\t<div style=" + Convert.ToChar(34) + "width:728px; height:90px;" + Convert.ToChar(34) + ">\n\n";

        //strIneractiveSQLMenu += "\n\t\t\t\t<img src=" + Convert.ToChar(34) + "../AD Images123/AD-TopMiddle.jpg" + Convert.ToChar(34) + ">";


        strIneractiveSQLMenu += "\n <script async src=" + Convert.ToChar(34) + "//pagead2.googlesyndication.com/pagead/js/adsbygoogle.js" + Convert.ToChar(34) + "></script>" +
        "\n <!-- FMEmainTopMiddleAD -->" +
        "\n <ins class=" + Convert.ToChar(34) + "adsbygoogle" + Convert.ToChar(34) +
        "\n\t style=" + Convert.ToChar(34) + "display:inline-block;width:728px;height:90px" + Convert.ToChar(34) +
        "\n\t data-ad-client=" + Convert.ToChar(34) + "ca-pub-8927282997247127" + Convert.ToChar(34) +
        "\n\t data-ad-slot=" + Convert.ToChar(34) + "4647261692" + Convert.ToChar(34) + "></ins>" +
        "\n <script>" +
        "\n (adsbygoogle = window.adsbygoogle || []).push({});" +
        "\n </script>";

        /*
        strIneractiveSQLMenu += "\n <script async src=" + Convert.ToChar(34) + "//pagead2.googlesyndication.com/pagead/js/adsbygoogle.js" + Convert.ToChar(34) + "></script>" +
        "\n <!-- Leaderboard-TopMiddle -->" +
        "\n <ins class=" + Convert.ToChar(34) + "adsbygoogle" + Convert.ToChar(34) +
        "\n\t style=" + Convert.ToChar(34) + "display:inline-block;width:728px;height:90px" + Convert.ToChar(34) +
        "\n\t data-ad-client=" + Convert.ToChar(34) + "ca-pub-3336950394503862" + Convert.ToChar(34) +
        "\n\t data-ad-slot=" + Convert.ToChar(34) + "3682012237" + Convert.ToChar(34) + "></ins>" +
        "\n <script>" +
        "\n (adsbygoogle = window.adsbygoogle || []).push({});" +
        "\n </script>";
        */
        strIneractiveSQLMenu += "\n\n\n\t\t\t</div>";

        strIneractiveSQLMenu += "\n\t\t</div>";

        ////TopRightBox
        //strIneractiveSQLMenu += "\n\t\t<!-- TopRightBox -->";

        //strIneractiveSQLMenu += "\n\t\t<div style="  + Convert.ToChar(34) + "border-width:0px;" +  Convert.ToChar(34) +
        //                            " id=" + Convert.ToChar(34) + "topRightAD" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t\t<div style=" + Convert.ToChar(34) + "height:78px;margin-bottom:0px;" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t<a href=" + Convert.ToChar(34) + "http://www.FundasMadeEasy.com/SQLInteractiveFundas/LoginTutorial.aspx" + Convert.ToChar(34) + ">";

        //if (strLearnerID != "")
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img  src=" + Convert.ToChar(34) + "../FundaBanner/WhiteBG.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum <= 25)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img src=" + Convert.ToChar(34) + "../FundaBanner/SQLGrey.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 25 && intRndNum <= 50)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img src=" + Convert.ToChar(34) + "../FundaBanner/SQLGreyGreen.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 50 && intRndNum <= 75)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img src=" + Convert.ToChar(34) + "../FundaBanner/LearnSQLOrange.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 75 && intRndNum <= 100)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img src=" + Convert.ToChar(34) + "../FundaBanner/LearnSQLOrangeGreen.jpg" + Convert.ToChar(34) + ">";


        //strIneractiveSQLMenu += "\n\t\t</a>";

        //strIneractiveSQLMenu += "\n\t\t\t</div>";

        //strIneractiveSQLMenu += "\n\t\t</div>";

        //strIneractiveSQLMenu = "";

        return strIneractiveSQLMenu;
    }
    public string BottomMiddle2ADs()
    {
            //<!-- Top Middle Poster AD -->
            //<div id='div-gpt-ad-1343810007679-4' style='width:720px;margin-left:auto;margin-right:auto;'>
            //    <img src="../AD Images/AD-TopBottom.jpg" style="border:0;margin-top:5px;" >
            //</div>

        //<!-- Bottom Middle Box -->
            //<div id='div-gpt-ad-1362650798669-0' style='width:300px; height:250px;margin-left:auto;margin-right:auto;'>
            //    <img src="../AD Images/ADBottomCenter.jpg" style="border:0;margin-top:5px;" >
            //</div>

        //Middle Poster
        //string strIneractiveSQLMenu = "\n\t\t<!-- Top Middle Poster AD -->";

        //strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "width:720px;margin-left:auto;margin-right:auto;" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t\t<img src=" + Convert.ToChar(34) + strADPath + "AD-TopBottom.jpg" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t</div>";

        //03-Jan-2015
        /*<script async src="//pagead2.googlesyndication.com/pagead/js/adsbygoogle.js"></script>
        <!-- FmeADTopBottom -->
        <ins class="adsbygoogle"
             style="display:inline-block;width:336px;height:280px"
             data-ad-client="ca-pub-8927282997247127"
             data-ad-slot="8937860499"></ins>
        <script>
        (adsbygoogle = window.adsbygoogle || []).push({});
        </script>*/

        string strIneractiveSQLMenu = "\n\t\t<!-- Bottom Middle Box -->";

        strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "width:300px; height:250px;margin-left:auto;margin-right:auto;" + Convert.ToChar(34) + ">\n\n";

        //strIneractiveSQLMenu += "\n\t\t\t<img src=" + Convert.ToChar(34) + strADPath + "ADBottomCenter.jpg" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n <script async src=" + Convert.ToChar(34) + "//pagead2.googlesyndication.com/pagead/js/adsbygoogle.js" + Convert.ToChar(34) + "></script>" +
            "\n <!-- FmeADTopBottom --> " +
            "\n <ins class=" + Convert.ToChar(34) + "adsbygoogle" + Convert.ToChar(34) +
            "\n style=" + Convert.ToChar(34) + "display:inline-block;width:336px;height:280px" + Convert.ToChar(34) +
            "\n data-ad-client=" + Convert.ToChar(34) + "ca-pub-8927282997247127" + Convert.ToChar(34) +
            "\n data-ad-slot=" + Convert.ToChar(34) + "8937860499" + Convert.ToChar(34) + "></ins>" +
            "\n <script> " +
            "\n (adsbygoogle = window.adsbygoogle || []).push({}); " +
            "\n </script> ";

        /*
        strIneractiveSQLMenu += "\n <script async src=" + Convert.ToChar(34) + "//pagead2.googlesyndication.com/pagead/js/adsbygoogle.js" + Convert.ToChar(34) + "></script>" +
            "\n <!-- MediumRectangle - ADTopBottom --> " +
            "\n <ins class=" + Convert.ToChar(34) + "adsbygoogle" + Convert.ToChar(34) +
            "\n style=" + Convert.ToChar(34) + "display:inline-block;width:300px;height:250px" + Convert.ToChar(34) +
            "\n data-ad-client=" + Convert.ToChar(34) + "ca-pub-3336950394503862" + Convert.ToChar(34) +
            "\n data-ad-slot=" + Convert.ToChar(34) + "3402810630" + Convert.ToChar(34) + "></ins>" +
            "\n <script> " +
            "\n (adsbygoogle = window.adsbygoogle || []).push({}); " +
            "\n </script> ";
        */
        strIneractiveSQLMenu += "\n\n\n\t\t</div>";

        //strIneractiveSQLMenu = "";

        return strIneractiveSQLMenu;

    }

    public string RightMost3Boxes()
    {
        //<div class="rightMostAD" style="width: 150px; height: 175px">
        //    <h2>Interactive SQL</h2>
        //    <h2>Learn Programmer Level SQL for Free</h2>
                
        //    <a target="_blank" rel="nofollow" href="">LAY OUT</a>
        //    <a target="_blank" rel="nofollow" href="">CODE</a>
        //    <a target="_blank" rel="nofollow" href="">DATABASE</a>
        //    <a target="_blank" rel="nofollow" href="">USER INTERFACE</a>
        //</div>

        string strIneractiveSQLMenu = "";

        Random rnd = new Random();
        int intRndNum = rnd.Next(1, 100); 

        //TopRightBox
        //strIneractiveSQLMenu = "\n\t\t<!-- TopRightBox -->"; 

        //strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "topRightAD" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t\t<div style=" + Convert.ToChar(34) + "height:78px;margin-bottom:0px;" + Convert.ToChar(34) + ">";

        ////LoginTutorial.aspx
        //strIneractiveSQLMenu += "\n\t\t<a href=" + Convert.ToChar(34) + "http://www.FundasMadeEasy.com/SQLInteractiveFundas/ADSQL_SUBQUERYUsage.aspx" + Convert.ToChar(34) + ">";

        //if (intRndNum <= 25)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "../FundaBanner/SQLGrey.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 25 && intRndNum <= 50)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "../FundaBanner/SQLGreyGreen.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 50 && intRndNum <= 75)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "../FundaBanner/LearnSQLOrange.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 75 && intRndNum <= 100)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "../FundaBanner/LearnSQLOrangeGreen.jpg" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t</a>";

        //strIneractiveSQLMenu += "\n\t\t\t</div>";

        //strIneractiveSQLMenu += "\n\t\t</div>";

         strIneractiveSQLMenu += "\n\t\t<!-- Top Right Most AD 1-->"; 

        //strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "rightMostAD" + Convert.ToChar(34) + ">&nbsp;";
        strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "width: 150px; height: 175px" + Convert.ToChar(34) + ">&nbsp;";

        //strIneractiveSQLMenu += "\n\t\t\t<h2>Interactive SQL</h2>";
        //strIneractiveSQLMenu += "\n\t\t\t<h2>Learn Programmer Level SQL for Free</h2>";

        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">LAY OUT</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">CODE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">DATABASE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">USER INTERFACE</a>";
        strIneractiveSQLMenu += "\n\t\t</div>";
				
        
        //<div class="rightMostAD">
        //    <h2>PROGRAMMING</h2>
        //    <a target="_blank" rel="nofollow" href="">LAY OUT</a>
        //    <a target="_blank" rel="nofollow" href="">CODE</a>
        //    <a target="_blank" rel="nofollow" href="">DATABASE</a>
        //    <a target="_blank" rel="nofollow" href="">USER INTERFACE</a>
        //</div>				

        strIneractiveSQLMenu += "\n\t\t<!-- Top Right Most AD 2-->";

        //strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "rightMostAD" + Convert.ToChar(34) + ">&nbsp;";
        strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "width: 150px; height: 175px" + Convert.ToChar(34) + ">&nbsp;";

        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">LAY OUT</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">CODE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">DATABASE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">USER INTERFACE</a>";
        strIneractiveSQLMenu += "\n\t\t</div>";

        //<div class="rightMostAD">
        //    <h2>REFERENCE</h2>
				
        //    <a target="_blank" rel="nofollow" href="">ONLINE</a>
				
        //    <a target="_blank" rel="nofollow" href="">PDF</a>
        //    <a rel="nofollow" target="_blank" href="">BOOKS</a>
        //</div>

       // strIneractiveSQLMenu += "\n\t\t<!-- Top Right Most AD 3-->";

        //strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "rightMostAD" + Convert.ToChar(34) + ">&nbsp;";
      //  strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "width: 150px; height: 175px" + Convert.ToChar(34) + ">&nbsp;";

        //strIneractiveSQLMenu += "\n\t\t\t<h2>REFERENCE</h2>";

        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">ONLINE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">PDF</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">BOOKS</a>";
      //  strIneractiveSQLMenu += "\n\t\t</div>";

        //<div class="rightMostAD">
        //    <h2>COMPUTER</h2>
        //    <a target="_top" href="">MONITOR</a>
        //    <a target="_top" href="">KEY BOARD</a>
        //    <a target="_top" href="">MOUSE</a>
        //</div>

        //strIneractiveSQLMenu += "\n\t\t<!-- Top Right Most AD 3-->";

        //strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "rightMostAD" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">MONITOR</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">KEY BOARD</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">MOUSE</a>";
        //strIneractiveSQLMenu += "\n\t\t</div>";

        return strIneractiveSQLMenu;
    }

    public string RightMost3Boxes(string strLearnerID)
    {
        //<div class="rightMostAD" style="width: 150px; height: 175px">
        //    <h2>Interactive SQL</h2>
        //    <h2>Learn Programmer Level SQL for Free</h2>

        //    <a target="_blank" rel="nofollow" href="">LAY OUT</a>
        //    <a target="_blank" rel="nofollow" href="">CODE</a>
        //    <a target="_blank" rel="nofollow" href="">DATABASE</a>
        //    <a target="_blank" rel="nofollow" href="">USER INTERFACE</a>
        //</div>

        string strIneractiveSQLMenu = "";

        //Random rnd = new Random();
        //int intRndNum = rnd.Next(1, 100);

        ////TopRightBox
        //strIneractiveSQLMenu = "\n\t\t<!-- TopRightBox -->";

        //strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "topRightAD" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t\t<div style=" + Convert.ToChar(34) + "height:78px;margin-bottom:0px;" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t<a href=" + Convert.ToChar(34) + "http://www.FundasMadeEasy.com/SQLInteractiveFundas/LoginTutorial.aspx" + Convert.ToChar(34) + ">";

        //if (intRndNum <= 25)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "../FundaBanner/SQLGrey.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 25 && intRndNum <= 50)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "../FundaBanner/SQLGreyGreen.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 50 && intRndNum <= 75)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "../FundaBanner/LearnSQLOrange.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 75 && intRndNum <= 100)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "../FundaBanner/LearnSQLOrangeGreen.jpg" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t</a>";

        //strIneractiveSQLMenu += "\n\t\t\t</div>";

        //strIneractiveSQLMenu += "\n\t\t</div>";

        strIneractiveSQLMenu += "\n\t\t<!-- Top Right Most AD 1-->";

        //strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "rightMostAD" + Convert.ToChar(34) + ">&nbsp;";
        strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "width: 150px; height: 175px" + Convert.ToChar(34) + ">&nbsp;";

        //strIneractiveSQLMenu += "\n\t\t\t<h2>Interactive SQL</h2>";
        //strIneractiveSQLMenu += "\n\t\t\t<h2>Learn Programmer Level SQL for Free</h2>";

        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">LAY OUT</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">CODE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">DATABASE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">USER INTERFACE</a>";
        strIneractiveSQLMenu += "\n\t\t</div>";


        //<div class="rightMostAD">
        //    <h2>PROGRAMMING</h2>
        //    <a target="_blank" rel="nofollow" href="">LAY OUT</a>
        //    <a target="_blank" rel="nofollow" href="">CODE</a>
        //    <a target="_blank" rel="nofollow" href="">DATABASE</a>
        //    <a target="_blank" rel="nofollow" href="">USER INTERFACE</a>
        //</div>				

        strIneractiveSQLMenu += "\n\t\t<!-- Top Right Most AD 2-->";

        //strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "rightMostAD" + Convert.ToChar(34) + ">&nbsp;";
        strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "width: 150px; height: 175px" + Convert.ToChar(34) + ">&nbsp;";

        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">LAY OUT</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">CODE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">DATABASE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">USER INTERFACE</a>";
        strIneractiveSQLMenu += "\n\t\t</div>";

        //<div class="rightMostAD">
        //    <h2>REFERENCE</h2>

        //    <a target="_blank" rel="nofollow" href="">ONLINE</a>

        //    <a target="_blank" rel="nofollow" href="">PDF</a>
        //    <a rel="nofollow" target="_blank" href="">BOOKS</a>
        //</div>

        strIneractiveSQLMenu += "\n\t\t<!-- Top Right Most AD 3-->";

        //strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "rightMostAD" + Convert.ToChar(34) + ">&nbsp;";
        strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "width: 150px; height: 175px" + Convert.ToChar(34) + ">&nbsp;";

        //strIneractiveSQLMenu += "\n\t\t\t<h2>REFERENCE</h2>";

        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">ONLINE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">PDF</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">BOOKS</a>";
        strIneractiveSQLMenu += "\n\t\t</div>";

        //<div class="rightMostAD">
        //    <h2>COMPUTER</h2>
        //    <a target="_top" href="">MONITOR</a>
        //    <a target="_top" href="">KEY BOARD</a>
        //    <a target="_top" href="">MOUSE</a>
        //</div>

        //strIneractiveSQLMenu += "\n\t\t<!-- Top Right Most AD 3-->";

        //strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "rightMostAD" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">MONITOR</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">KEY BOARD</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">MOUSE</a>";
        //strIneractiveSQLMenu += "\n\t\t</div>";

        return strIneractiveSQLMenu;
    }

    public string RightMost3Boxes(string strLearnerID, string strHomePage)
    {
        //<div class="rightMostAD" style="width: 150px; height: 175px">
        //    <h2>Interactive SQL</h2>
        //    <h2>Learn Programmer Level SQL for Free</h2>

        //    <a target="_blank" rel="nofollow" href="">LAY OUT</a>
        //    <a target="_blank" rel="nofollow" href="">CODE</a>
        //    <a target="_blank" rel="nofollow" href="">DATABASE</a>
        //    <a target="_blank" rel="nofollow" href="">USER INTERFACE</a>
        //</div>

        string strIneractiveSQLMenu = "";

        Random rnd = new Random();
        int intRndNum = rnd.Next(1, 100);

        ////TopRightBox
        //strIneractiveSQLMenu = "\n\t\t<!-- TopRightBox -->";

        //strIneractiveSQLMenu += "\n\t\t<div id=" + Convert.ToChar(34) + "topRightAD" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t\t<div style=" + Convert.ToChar(34) + "height:78px;margin-bottom:0px;" + Convert.ToChar(34) + ">";
    
        ////strIneractiveSQLMenu += "\n\t\t<a href=" + Convert.ToChar(34) + "http://www.FundasMadeEasy.com/SQLInteractiveFundas/LoginTutorial.aspx" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t<a href=" + Convert.ToChar(34) + "http://www.fundasmadeeasy.com/SQLInteractiveFundas/ADSQL_SUBQUERYUsage.aspx" + Convert.ToChar(34) + ">";

        //if (intRndNum <= 25)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "FundaBanner/SQLGrey.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 25 && intRndNum <= 50)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "FundaBanner/SQLGreyGreen.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 50 && intRndNum <= 75)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "FundaBanner/LearnSQLOrange.jpg" + Convert.ToChar(34) + ">";
        //else if (intRndNum > 75 && intRndNum <= 100)
        //    strIneractiveSQLMenu += "\n\t\t\t\t<img id='tpRightAD' src=" + Convert.ToChar(34) + "FundaBanner/LearnSQLOrangeGreen.jpg" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t</a>";

        //strIneractiveSQLMenu += "\n\t\t\t</div>";

        //strIneractiveSQLMenu += "\n\t\t</div>";

        strIneractiveSQLMenu += "\n\t\t<!-- Top Right Most AD 1-->";

        //strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "rightMostAD" + Convert.ToChar(34) + ">&nbsp;";
        strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "width: 150px; height: 175px" + Convert.ToChar(34) + ">&nbsp;";

        //strIneractiveSQLMenu += "\n\t\t\t<h2>Interactive SQL</h2>";
        //strIneractiveSQLMenu += "\n\t\t\t<h2>Learn Programmer Level SQL for Free</h2>";

        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">LAY OUT</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">CODE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">DATABASE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">USER INTERFACE</a>";
        strIneractiveSQLMenu += "\n\t\t</div>";


        //<div class="rightMostAD">
        //    <h2>PROGRAMMING</h2>
        //    <a target="_blank" rel="nofollow" href="">LAY OUT</a>
        //    <a target="_blank" rel="nofollow" href="">CODE</a>
        //    <a target="_blank" rel="nofollow" href="">DATABASE</a>
        //    <a target="_blank" rel="nofollow" href="">USER INTERFACE</a>
        //</div>				

        strIneractiveSQLMenu += "\n\t\t<!-- Top Right Most AD 2-->";

        //strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "rightMostAD" + Convert.ToChar(34) + ">&nbsp;";
        strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "width: 150px; height: 175px" + Convert.ToChar(34) + ">&nbsp;";

        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">LAY OUT</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">CODE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">DATABASE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">USER INTERFACE</a>";
        strIneractiveSQLMenu += "\n\t\t</div>";

        //<div class="rightMostAD">
        //    <h2>REFERENCE</h2>

        //    <a target="_blank" rel="nofollow" href="">ONLINE</a>

        //    <a target="_blank" rel="nofollow" href="">PDF</a>
        //    <a rel="nofollow" target="_blank" href="">BOOKS</a>
        //</div>

       //strIneractiveSQLMenu += "\n\t\t<!-- Top Right Most AD 3-->";

        //strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "rightMostAD" + Convert.ToChar(34) + ">&nbsp;";
       //strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "width: 150px; height: 175px" + Convert.ToChar(34) + ">&nbsp;";

        //strIneractiveSQLMenu += "\n\t\t\t<h2>REFERENCE</h2>";

        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">ONLINE</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">PDF</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">BOOKS</a>";
       // strIneractiveSQLMenu += "\n\t\t</div>";

        //<div class="rightMostAD">
        //    <h2>COMPUTER</h2>
        //    <a target="_top" href="">MONITOR</a>
        //    <a target="_top" href="">KEY BOARD</a>
        //    <a target="_top" href="">MOUSE</a>
        //</div>

        //strIneractiveSQLMenu += "\n\t\t<!-- Top Right Most AD 3-->";

        //strIneractiveSQLMenu += "\n\t\t<div class=" + Convert.ToChar(34) + "rightMostAD" + Convert.ToChar(34) + ">";

        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">MONITOR</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">KEY BOARD</a>";
        //strIneractiveSQLMenu += "\n\t\t\t<a target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + " href=" + Convert.ToChar(34) + Convert.ToChar(34) + ">MOUSE</a>";
        //strIneractiveSQLMenu += "\n\t\t</div>";

        return strIneractiveSQLMenu;
    }

    //Right Most Middle WideSkyScraper AD
    public string MiddleWideSkyAD()
    {
        //<div style="padding-left:1px;">
        //    <!-- WideSkyScraper -->
        //    <div id="div-gpt-ad-1357306838470-0" class="wideSkyAD">
        //    <!-- Horizontal Ads -->
        //        <img src="../AD Images/AD-RightMiddle.jpg" style="border:0;margin-top:5px;" >
        //    </div>
        //</div>

        //03-Jan-2015
        /*
        <script async src="//pagead2.googlesyndication.com/pagead/js/adsbygoogle.js"></script>
        <!-- FmeADRightMiddle -->
        <ins class="adsbygoogle"
             style="display:inline-block;width:300px;height:600px"
             data-ad-client="ca-pub-8927282997247127"
             data-ad-slot="7181925691"></ins>
        <script>
        (adsbygoogle = window.adsbygoogle || []).push({});
        </script>*/

        string strIneractiveSQLMenu = "\n\t\t<!-- WideSky AD -->";

        strIneractiveSQLMenu += "\n\t\t<div style=" + Convert.ToChar(34) + "padding-left:1px;" + Convert.ToChar(34) + ">";
        strIneractiveSQLMenu += "\n\t\t\t<div class=" + Convert.ToChar(34) + "wideSkyAD" + Convert.ToChar(34) + ">\n\n";

        //strIneractiveSQLMenu += "\n\t\t\t<img src=" + Convert.ToChar(34) + strADPath + "AD-RightMiddle.jpg" + Convert.ToChar(34) + ">";

        strIneractiveSQLMenu += "\n <script async src=" + Convert.ToChar(34) + "//pagead2.googlesyndication.com/pagead/js/adsbygoogle.js" + Convert.ToChar(34) + "></script>" +
            "\n <!-- FmeADRightMiddle --> " +
            "\n <ins class=" + Convert.ToChar(34) + "adsbygoogle" + Convert.ToChar(34) +
            "\n style=" + Convert.ToChar(34) + "display:inline-block;width:120px;height:600px" + Convert.ToChar(34) +
            "\n data-ad-client=" + Convert.ToChar(34) + "ca-pub-8927282997247127" + Convert.ToChar(34) +
            "\n data-ad-slot=" + Convert.ToChar(34) + "7181925691" + Convert.ToChar(34) + "></ins>" +
            "\n <script> " +
            "\n (adsbygoogle = window.adsbygoogle || []).push({});" +
            "\n </script>";
        /*
        strIneractiveSQLMenu += "\n <script async src=" + Convert.ToChar(34) + "//pagead2.googlesyndication.com/pagead/js/adsbygoogle.js" + Convert.ToChar(34) + "></script>" +
            "\n <!-- Skyscraper-ADRightMiddle --> " +
            "\n <ins class=" + Convert.ToChar(34) + "adsbygoogle" + Convert.ToChar(34) + 
            "\n style=" + Convert.ToChar(34) + "display:inline-block;width:120px;height:600px" + Convert.ToChar(34) + 
            "\n data-ad-client=" + Convert.ToChar(34) + "ca-pub-3336950394503862" + Convert.ToChar(34) + 
            "\n data-ad-slot=" + Convert.ToChar(34) + "8112211836" + Convert.ToChar(34) + "></ins>" +
            "\n <script> " +
            "\n (adsbygoogle = window.adsbygoogle || []).push({});" +
            "\n </script>";
        */

        strIneractiveSQLMenu += "\n\n\n\t\t\t</div>";
        strIneractiveSQLMenu += "\n\t\t</div>";

        //strIneractiveSQLMenu = "";

        return strIneractiveSQLMenu;

    }

    public string GoToTop()
    {
        //<table border="0" align="right">
        //    <tr>
        //        <td><a href="#"  class="topnav2" onclick="window.scroll(); return false"><font size="4">Top</font></a><br /><br /></td>
        //    </tr>
        //</table>

        string strIneractiveSQLMenu = "\n\t\t<!-- Scroll to the Top -->";

        strIneractiveSQLMenu += "\n\t\t<table border=" + Convert.ToChar(34) + "0" + Convert.ToChar(34) + " align=" + Convert.ToChar(34) + "right" + Convert.ToChar(34) + " >";
        strIneractiveSQLMenu += "\n\t\t\t<tr><td>";

        strIneractiveSQLMenu += "\n\t\t\t<a href=" + Convert.ToChar(34) + "#" + Convert.ToChar(34) + " class=" + Convert.ToChar(34) + "topnav2" + Convert.ToChar(34) +
            " onclick=" + Convert.ToChar(34) + "window.scroll(); return false" + Convert.ToChar(34) + ">" +
            "<font size=" + Convert.ToChar(34) + "4" + Convert.ToChar(34) + "><b>Show Top</b></font></a><br /><br />";

        strIneractiveSQLMenu += "\n\t\t\t</td></tr>";        
        strIneractiveSQLMenu += "\n\t\t</table>";

        return strIneractiveSQLMenu;
    }
}