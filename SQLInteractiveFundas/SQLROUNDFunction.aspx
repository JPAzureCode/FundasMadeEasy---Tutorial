<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLROUNDFunction.aspx.cs" Inherits="SQLROUNDFunction" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL ROUND Function </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLROUNDFunction.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLROUNDFunction.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLROUNDFunction.aspx"));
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
            <h1 class="mainheading"> SQL <span class="style_h1"> - ROUND Function </span></h1>           

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLLENFunction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLUPPERFunction.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - SQL ROUND Function </h2>

            <br />
            <div class="runtext15">

                The <b>ROUND</b> function is a numeric function that is used to round a numeric value, positive or negative to the specified number of decimals. 
                The  data type can be either int (tiny, small, big), decimal, numeric, money or smallmoney.
                <br /><br />

                <h2 class="subheading">SQL ROUND SYNTAX </h2>
                <br />

                <div class="codehighlight">
                    Select ROUND(columnname,decimals) FROM tablename<br />
                </div>

                <br />

                Note: You can substitute the columnname with a value also. 
                <br /><br />

                <h2 class="subheading">Round Function Example 1</h2>
                <br />

                The <b>Products</b> table has the following records:
                <br /><br />

                <!-- Products Table -->
                <div id="divProductsTbl" runat="server"></div>
                <br />

                To calculate the price of all the products without the decimal values, use the 'Round' 
                function on the 'ProductPrice' column as shown below.
                <br /><br />
                        
                <div class="codehighlight">
                    Select ROUND(ProductPrice,0) as ProductPrice from Products
                    <br />
                </div>
                <br />

                <div id="divROUNDFunction" runat="server"></div>
                <br />

                <h2 class="subheading">Example 2 </h2>
                <br />
                
                Now if only a single decimal value is required, you can do so as shown below
                <br /><br />
                        
                <div class="codehighlight">
                    Select ROUND(ProductPrice,1) as ProductPrice from Products
                    <br />
                </div>
                <br />

                <div id="divROUNDFunction2" runat="server"></div><br /><br />
                
               
        </div>  <!-- closing runtext15 -->
        <div class="topic">
                <div class="Previous"><a class="topic" href="SQLLENFunction.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class="topic" href="SQLUPPERFunction.aspx">Next Chapter »</a></div>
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
