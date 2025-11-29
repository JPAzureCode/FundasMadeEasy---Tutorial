<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLSUMFunction.aspx.cs" Inherits="SQLInteractiveFundas_SQLSUMFunction" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL SUM Function </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLSUMFunction.aspx"));        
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
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLSUMFunction.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLSUMFunction.aspx"));
            %>
		</div>

		<div id="main">			
            <h1 class="mainheading"> SQL <span class="style_h1"> - SUM Function </span></h1><br />
            <!-- Error message from other pages -->

            <br />
            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLCOUNTFunction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLMINFunction.aspx">Next Chapter »</a></div>
            </div>

            <h2 class="subheading">SQL Tutorial - SQL SUM Function</h2>

            <br />
            <div class="runtext15">
                The <b>SUM</b> Function is used to get the sum of a specified field from a  given set of records.<br /><br />

                <h2 class="subheading">SQL SUM() SYNTAX</h2>                        
                        <div class="codehighlight">
                        Select SUM(column_name) from tablename;
                        <br />
                        </div><br /> 
                         <h2 class="subheading">The SUM Function Example</h2>   
                        <br />
                The <b>Products</b> table has the following records: <br /><br />
                  
                        <div id="divProductsTbl" runat="server"> </div><br /><br />  
                        To obtain the 
                sum of the prices of the products, use the 'sum' function on the ProductPrice column as shown below.                  
                <br /><br />
                        <div class="codehighlight">
                        Select SUM(ProductPrice) as 
                            ProductTotal From Products;
                        <br />
                        </div> 
                        <br />
                <div id="divColumnName" runat="server"> </div><br /><br /> 



    </div>  <!-- closing runtext15 -->

    <div class="topic">
            <div class="Previous"><a class="topic" href="SQLCOUNTFunction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLMINFunction.aspx">Next Chapter »</a></div>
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
