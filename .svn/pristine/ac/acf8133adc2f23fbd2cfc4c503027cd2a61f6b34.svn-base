<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLGETDATEFunction.aspx.cs" Inherits="SQLInteractiveFundas_SQLGETDATEFunction" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL GETDATE Function </title>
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
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLGETDATEFunction.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLGETDATEFunction.aspx"));
            %>
		</div>

		<div id="main">			
            <h1 class="mainheading"> SQL <span class="style_h1"> - GETDATE Function </span></h1><br />
            <!-- Error message from other pages -->

            <br />
            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLLOWERFunction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLDATEADDFunction.aspx">Next Chapter » SQL DATEADD Function</a></div>
            </div>

            <h2 class="subheading">SQL Tutorial - SQL GETDATE Function </h2>

            <br />
            <div class="runtext15">
                The <b>GETDATE()</b> function returns the current date and time.<br /><br />
                        
                To understand <b>GETDATE</b> function in more details consider the below SQL command:<br /><br />
                 
                        <div class="codehighlight">
                        SELECT GETDATE() AS CurrentDateTime <br />
                        </div><br /><br />  

                <!-- Products Table -->
                <div id="divProductsTbl" runat="server"></div><br /><br />

                <b>GETDATE</b> function is most useful when we need to record the time of a particular transaction happens.<br /><br />

                To find the day of week (like Monday,Friday etc.,) consider the below SQL command.<br />
                For Example consider the date: May 01<sup>st</sup> 2013 is an <b>Wednesday</b>.<br /><br /> 
                        <div class="codehighlight">
                        SELECT datename(dw,getdate()) AS dayofweek <br />
                        </div><br /><br />  

                <!-- Products Table -->
                <div id="divFINDDAYOFWEEK" runat="server"></div><br /><br />

                <b>Note:</b> This SQL Command will provide the current date details only.<br /><br />
                
    </div>  <!-- closing runtext15 -->

    <div class="topic">
    <div class="Previous"><a class="topic" href="SQLLOWERFunction.aspx">« Previous Chapter</a></div>
    <div class="movenext"><a class="topic" href="SQLDATEADDFunction.aspx">Next Chapter » SQL DATEADD Function</a></div>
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
