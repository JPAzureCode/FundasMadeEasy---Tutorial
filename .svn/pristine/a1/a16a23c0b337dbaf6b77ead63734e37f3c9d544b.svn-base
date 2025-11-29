<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLDATEPARTFunction.aspx.cs" Inherits="SQLInteractiveFundas_SQLDATEPARTFunction" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL DATEPART Function </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner(""));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
		<!-- Ads -->
		<%
		    //Top Middle Row 3 AD's    
            Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		%>
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLDATEPARTFunction.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLDATEPARTFunction.aspx"));
            %>
		</div>

		<div id="main">			
            <h1 class="mainheading"> SQL <span class="style_h1"> - DATEPART Function </span></h1><br />
            <!-- Error message from other pages -->

            <br />
            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLDATEDIFFFunction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="#">Next Chapter » Update SQL</a></div>
            </div>

            <h2 class="subheading"> SQL Tutorial - SQL DATEPART Function </h2>

            <br />
            <div class="runtext15">
                The DATEPART() function is used to return a single part of a date/time, such as year, month, day, hour, minute, etc.<br />
                <br />

            <h2 class="subheading"> SQL DATEPART SYNTAX </h2>
                        <div class="codehighlight">
                        DATEPART(datepart,date)
                        <br />
                        </div><br /><br /> 

        The below table lists the <b>dateparts</b> and abbreviations recognized by SQL.<br /><br />

              
              <table border="1" >
              <tr>
                  <td width="150" style="background-color: #2b50c1; color: #FFFFFF"><b>Datepart</b></td>
                  <td width="250" style="background-color: #2b50c1; color: #FFFFFF"><b>Abbreviations</b></td>

              </tr>
              <tr><td>Year</td><td>yy, yyyy</td></tr>
              <tr><td>quarter</td><td>qq, q</td></tr>
              <tr><td>Month</td><td>mm, m</td></tr>
              <tr><td>dayofyear</td><td>dy, y</td></tr>
              <tr><td>Day</td><td>dd, d</td></tr>
              <tr><td>Week</td><td>wk, ww</td></tr>
              <tr><td>Hour</td><td>hh</td></tr>
              <tr><td>minute</td><td>mi, n</td></tr>
              <tr><td>second</td><td>ss, s</td></tr>
              <tr><td>millisecond</td><td>ms</td></tr>
              </table>
              <br /><br />

              To understand DATEPART() function in more detail consider an <b>Orders</b> table which is having following record:
                <br /><br />
                <div id="divOrdersTbl" runat="server"> </div><br /><br /> 
                
              Now suppose based on the above table, and OrderId, If you want to find single part of a date, such as year, month, day, from the OrderDate then you can do so by using the following command:
                <br /><br />

                        <div class="codehighlight">
                        SELECT DATEPART(yyyy,OrderDate) AS OrderYear,<br />
                        DATEPART(mm,OrderDate) AS OrderMonth,<br />
                        DATEPART(dd,OrderDate) AS OrderDay<br />
                        FROM Orders<br />
                        WHERE OrderID = 1001<br />
                        </div>
                        <br /><br />  
                
                <div id="divDATEPARTFunction" runat="server"> </div><br /><br />
                                               
    </div>  <!-- closing runtext15 -->

    <div class="topic">
    <div class="Previous"><a class="topic" href="SQLDATEDIFFFunction.aspx">« Previous Chapter</a></div>
    <div class="movenext"><a class="topic" href="#">Next Chapter » SQL</a></div>
    </div>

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
