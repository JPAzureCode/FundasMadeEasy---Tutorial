<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLGROUPBYFunction.aspx.cs" Inherits="SQLInteractiveFundas_SQLGROUPBY" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL GROUP BY Function </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLGROUPBYFunction.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
		
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLGROUPBYFunction.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLGROUPBYFunction.aspx"));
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
            <h1 class="mainheading"> SQL <span class="style_h1"> - GROUP BY Function </span></h1>

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLAVGFunction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLHAVINGClause.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading"> SQL Tutorial - SQL GROUP BY Function </h2>
            <br />

            <div class="runtext15">

                The GROUP BY clause in SQL Server is used to arrange identical data into groups.
                <br /><br />        

                The GROUP BY clause always follows the WHERE clause in a SELECT statement and precedes the ORDER BY clause.<br /><br />

                <h2 class="subheading">SQL GROUP BY Syntax: </h2><br />
                The GROUP BY clause must follow the conditions in the WHERE clause and must precede the ORDER BY clause if one is used.<br /><br />
                        
                <div class="codehighlight">
                    SELECT column1, column2<br />
                    FROM tablename<br />
                    WHERE [ conditions ]<br />
                    GROUP BY column1, column2<br />
                    ORDER BY column1, column2<br />
                </div>
                <br /> 
               
                <h2 class="subheading"> GROUP BY Example</h2>  
                <br /> 

                The <b>Products</b> table has the following records.
                <br /><br />

                <!-- Products Table -->
                <div id="divProductsTbl" runat="server"> </div>
                <br />

                To know the total of the ProductPrice under each Product, the GROUP BY clause can be used as shown below.
                <br /><br />

                <div class="codehighlight">
                    SELECT ProductName, SUM (ProductPrice) as TotalPrice <br />FROM<br /> Products <br />
                    GROUP BY ProductName <br />
                </div>
                <br /> 

                 <div id="divGROUPBYFunction" runat="server"> </div>
                 <br /><br />
                                       
        </div>  <!-- closing runtext15 -->

        <div class="topic">
                <div class="Previous"><a class="topic" href="SQLAVGFunction.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class="topic" href="SQLHAVINGClause.aspx">Next Chapter »</a></div>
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
