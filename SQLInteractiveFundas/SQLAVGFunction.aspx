<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLAVGFunction.aspx.cs" Inherits="SQLInteractiveFundas_SQLAVGFunction" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL AVG() Function </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLAVGFunction.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLAVGFunction.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLAVGFunction.aspx"));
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
            <h1 class="mainheading"> SQL <span class="style_h1"> - AVG Function </span></h1>

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLLOWERFunction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLGROUPBYFunction.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - SQL AVG Function</h2>
            <br />
            
            <div class="runtext15">

                The <b>AVG</b> function is used to find out the average value of a specified column among a given set of records.
                <br /><br />

                <h2 class="subheading">SQL AVG() SYNTAX</h2>
                <br />
                                        
                <div class="codehighlight">
                    Select AVG (column_name) from tablename;
                    <br />
                </div>
                <br />            

                The <b>Products</b> table has the following records:
                <br /><br />

                <!-- Products Table -->
                <div id="divProductsTbl" runat="server"></div>
                <br />

                To calculate the average price of all the products, the 'avg' function is used on the <b>ProductPrice</b> 
                column as shown below:
                <br /><br />
                        
                <div class="codehighlight">
                    Select AVG (ProductPrice) from Products;
                    <br />
                </div><br />

                <div id="divAVGFunction" runat="server"></div>
                <br />
                    
                Since SQL Server returns the value with its own default column name, we can assign an alternate meaningful 
                name through the SQL command as shown below:
                <br /><br />

                <div class="codehighlight">
                Select AVG (ProductPrice) as AvgPrice FROM Products;
                <br />
                </div> 
                <br />

                <div id="divAVGColumnName" runat="server"></div>
                <br /><br />
                
        </div>  <!-- closing runtext15 -->

        <div class="topic">
                <div class="Previous"><a class="topic" href="SQLLOWERFunction.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class="topic" href="SQLGROUPBYFunction.aspx">Next Chapter »</a></div>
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