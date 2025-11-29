<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLFunction.aspx.cs" Inherits="SQLInteractiveFundas_SQLFunction" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Functions </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />
</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;">

<form id="form1" runat="server">

<div id="top">
	<%
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLFunction.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
		<!-- Ads -->
		<%
		    //Top Middle Row 3 AD's    
            //Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		%>
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLFunction.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLFunction.aspx"));
            %>
		</div>

		<div id="main">	
		    <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		    %>
		    <div style="clear:both;"></div>
        		
            <h1 class="mainheading"> SQL <span class="color_h1"> - Functions </span></h1><br />

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLCreateDB.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLCOUNTFunction.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - SQL Functions </h2>

            <br />
            <div class="runtext15">
                SQL functions are built into SQL Server database and are available for various appropriate uses for processing string or numerical data. 
                Functions always return a value. They are known as one word commands. Most functions take in input parameters to return a value, though 
                this may not be true all the time, eg: GetDate() function returns the current date without taking in any input parameters. SQl Server 
                functions are both deterministic and non deterministic. They are deterministic when anytime they are called these functions always return 
                the same result by using a specific set of input values. Examples are DateDiff, ISNull, IsNumeric, Round etc. They are non deterministic when
                they return a different result everytime they are called even with the same set of input values. Examples are GetDate,NewID,
                Current_Timestamp etc.
                <br /><br />

                A few of the built in functions that we use regularly in SQL Server is given below:
                <br />

                <ul>
                <h2 class="subheading">String Functions</h2><br />
                    <li>Len</li> 
                     <li>LTrim </li>
                     <li>RTrim</li> 
                     <li>Left </li>
                     <li>Substring</li> 
                     <li>Replace </li>
                     <li>Reverse</li> 
                     <li>CharIndex </li>
                     <li>PatIndex</li> 
                     <li>Upper </li>
                     <br /><br />

                 <h2 class="subheading">Numeric Functions</h2><br />
                     <li>Count</li> 
                     <li>Round</li> 
                     <li>IsNumeric </li>
                     <li>Abs </li>
                     <li>Ceiling</li> 
                     <li>Floor </li>
                     <li>Sqrt</li> 
                     <li>Rand </li>
                     <li>Square</li> 
                     <br /><br />

                 <h2 class="subheading">Date Functions </h2><br />
                       <li>They have been covered <a href="SQLDates.aspx">here.</a></li> 
                </ul>
                <br /><br />                        

            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLCreateDB.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLCOUNTFunction.aspx">Next Chapter »</a></div>
            </div>
            <br />

        <%
		    //Bottom Middle 2 AD's    
            Response.Write(objSQLLeftMenu.BottomMiddle2ADs());
		%>			
		</div> <!-- Closing Div for main -->
		
		<div id="rightTutLinks">
        <%
            Response.Write(objSQLLeftMenu.RightMost3Boxes());
        %>
		
        <%
            Response.Write(objSQLLeftMenu.MiddleWideSkyAD());
        %>

		</div>
		<div style="clear:both;"></div>
		<hr />
		<div id="footer">
			<br>
                
			<%
                Response.Write(objSQLFundasCommon.FundaFooterCode());
		    %>			
            
			<%
                //clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
                Response.Write(objSQLFundasCommon.FooterTextCode());
                objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null;	    
		     %>							
		</div> 
	</div>
</div>

</form>
</body>
</html>
