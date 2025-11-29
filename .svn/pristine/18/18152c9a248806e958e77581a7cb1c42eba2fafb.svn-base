<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLCONCATFunction.aspx.cs" Inherits="SQLInteractiveFundas_SQLCONCATFunction" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL CONCAT Function </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLCONCATFunction.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLCONCATFunction.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLCONCATFunction.aspx"));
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
            <h1 class="mainheading"> SQL <span class="style_h1"> - CONCAT Function</span></h1>

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLRANDFunction.aspx">« Previous Chapter</a></div>
            <!--<div class="movenext"><a class="topic" href="SQLGROUPBYFunction.aspx">Next Chapter »</a></div>-->
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - CONCAT Function </h2>
            <br />

            <div class="runtext15">

                The <b>CONCAT</b> function is used to concatenate two specified strings to form a single string. 
                <br /><br />

                <h2 class="subheading">Concat Syntax</h2><br />
                <div class="codehighlight">
                    Select firststring + secondstring as CompleteString 
                    <br />
                </div> 
                <br /> 

                The plus sign is used to concatenate two strings. To add space between two strings use space enclosed in single quotes like so(' '). 
                This will be useful in cases wherein you have the first name in one column and the last name in another. To obtain a combination 
                of the first name and last name together in a single column called as full name you need to concatenate the value from a FirstName column 
                and the value of a LastName column to form a name such as John Smith. The ' ' provides the space between John and Smith.
                <br />  <br /> 

                <h2 class="subheading">The Concat Example</h2>
                <br />                       

                The <b>Products</b> table has the following records:
                <br /><br />

                <div id="divProductsTbl" runat="server"> </div>
                <br />

                To concatenate the ProductID with ProductNames by using a '-' to separate them, the concat function can be used as shown below.
                <br /><br />

                <div class="codehighlight">
                    SELECT (ProductID +' '+'-'+' '+ ProductName ) AS Product FROM Products; <br />
                </div> 
                <br /> 

                <div id="divCONCATFuntion" runat="server"> </div>
                <br /><br />
                            
        </div>  <!-- closing runtext15 -->

        <div class="topic">
                <div class="Previous"><a class="topic" href="SQLRANDFunction.aspx">« Previous Chapter</a></div>
                <!--<div class="movenext"><a class="topic" href="SQLGROUPBYFunction.aspx">Next Chapter »</a></div>-->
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
