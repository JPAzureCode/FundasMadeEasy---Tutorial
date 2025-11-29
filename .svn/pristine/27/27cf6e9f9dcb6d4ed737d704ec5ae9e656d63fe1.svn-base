<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLSQRTFunction.aspx.cs" Inherits="SQLInteractiveFundas_SQLSQRTFunction" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL SQRT Function </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLSQRTFunction.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLSQRTFunction.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLSQRTFunction.aspx"));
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
            <h1 class="mainheading"> SQL <span class="style_h1"> - SQRT Function </span></h1>

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLSubstring.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLRANDFunction.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - SQL SQRT Function </h2>

            <br />
            <div class="runtext15">

                The <b>SQRT</b> function is used to get the square root of any number.
                <br /><br />
                
                <h2 class="subheading">SQL SQRT() SYNTAX</h2>
                <br />
                                        
                <div class="codehighlight">
                    Select SQRT();
                    <br />
                </div>
                <br /> 
                
                <h2 class="subheading">The SQRT Function Example</h2>   
                <br />
                
                <div class="codehighlight">
                    Select SQRT(16) as SquareRoot;<br />
                </div>
                <br />

                Here the input parameter is 16.
                <br /><br />  

                <div id="divSQRTFunction" runat="server"> </div>
                <br />
                                       
                Consider the <b>Products</b> table which has the following records:
                <br /><br />

                <div id="divProductsTbl" runat="server"> </div>
                <br /> 

                To calculate the square root of all the prices of the products, use the Sqrt function on the ProductPrice column as shown below.
                <br /><br />

                <div class="codehighlight">
                    SELECT ProductName, SQRT(ProductPrice) SqrtPrice FROM Products;<br />
                </div>
                <br />
                
                <div id="divSQRTFunctionTbl" runat="server"> </div>
                <br /><br /> 
               
        </div>  <!-- closing runtext15 -->

        <div class="topic">
                <div class="Previous"><a class="topic" href="SQLSubstring.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class="topic" href="SQLRANDFunction.aspx">Next Chapter »</a></div>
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