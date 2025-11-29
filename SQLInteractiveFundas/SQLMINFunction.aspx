<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLMINFunction.aspx.cs" Inherits="SQLInteractiveFundas_SQLMINFunction" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL MIN Function </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLMINFunction.aspx"));        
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
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLMINFunction.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLMINFunction.aspx"));
            %>
		</div>

		<div id="main">			
            <h1 class="mainheading"> SQL <span class="style_h1"> - MIN Function</span></h1><br />
            <!-- Error message from other pages -->

            <br />
            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLSUMFunction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLMAXFunction.aspx">Next Chapter »</a></div>
            </div>

            <h2 class="subheading"> SQL Tutorial - SQL MIN Function </h2>

            <br />
            <div class="runtext15">
                The <b>MIN</b> function is used to find out the minimum value in a specified column among a given set of records.<br />
                <br />
                 <h2 class="subheading">SQL MIN SYNTAX</h2>                        
                        <div class="codehighlight">
                        Select MIN (column_name) from tablename;
                        <br />
                        </div><br /> 
                Consider the <b>Products</b> table which has the following records:<br /><br />

                 <!-- Products Table -->
                <div id="divProductsTbl" runat="server"> </div><br />
                <br />

                To fetch the least value of a product, the min function can be used on the <b>ProductPrice</b> column as shown below:
                <br /><br />
                        <div class="codehighlight">
                        Select MIN(ProductPrice) as MinProductPrice FROM Products;
                        <br /></div> 

                        <br /><br />

                <div id="divMinFunction" runat="server"> </div>
                <br /><br />

                
    </div>  <!-- closing runtext15 -->

    <div class="topic">
            <div class="Previous"><a class="topic" href="SQLSUMFunction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLMAXFunction.aspx">Next Chapter »</a></div>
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
