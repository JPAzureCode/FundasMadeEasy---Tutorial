<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLRANDFunction.aspx.cs" Inherits="SQLInteractiveFundas_SQLRANDFunction" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL RAND Function </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLRANDFunction.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLRANDFunction.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLRANDFunction.aspx"));
            %>
		</div>

		<div id="main">			
		    <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		    %>
		    <div style="clear:both;"></div>

            <br />
            <h1 class="mainheading"> SQL <span class="style_h1"> - RAND Function </span></h1>

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLSQRTFunction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLCONCATFunction.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - SQL RAND Function </h2>
            <br />

            <div class="runtext15">
                SQL Server has a built in random function that can be used to produce random 
                float numbers <br />between 0 and 1.<br /><br />

                <div class="codehighlight">
                    Select RAND( ), RAND( ), RAND( );
                    <br />
                </div> 
                <br />

                <div id="divProductsTbl" runat="server"> </div>
                <br />

                When invoked with an integer argument, <b>RAND( )</b> uses that value to seed the random number generator.
                Each time you seed the generator with a given value, <b>RAND( )</b> will produce a repeatable series of numbers:<br /><br />

                <div class="codehighlight">
                    SELECT RAND(1), RAND( ), RAND( );
                    <br />
                </div> 
                <br />

                <div id="divRand1" runat="server"> </div>
                <br />

                You can use <b>ORDER BY RAND()</b> to randomize a set of rows or values as follows:

                To understand <b>ORDER BY RAND()</b> function consider an <b>Products</b> table which is having following records:
                <br /><br />
                
                <div class="codehighlight">
                    SELECT * FROM Products;
                    <br />
                </div> 
                <br />

                <div id="divProductsTbl1" runat="server"> </div>
                <br />

                Now use the following commands:
                <br /><br />
                
                <div class="codehighlight">
                    SELECT * FROM Products ORDER BY RAND();
                    <br />
                </div> 
                <br />

                <div id="divRANDFunction" runat="server"> </div>
                <br /><br />

                               
        </div>  <!-- closing runtext15 -->

        <div class="topic">
        <div class="Previous"><a class="topic" href="SQLSQRTFunction.aspx">« Previous Chapter</a></div>
        <div class="movenext"><a class="topic" href="SQLCONCATFunction.aspx">Next Chapter »</a></div>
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
