<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLHAVINGClause.aspx.cs" Inherits="SQLInteractiveFundas_SQLHAVINGClause" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL HAVING Clause </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLHAVINGClause.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLHAVINGClause.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLHAVINGClause.aspx"));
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
            <h1 class="mainheading"> SQL <span class="style_h1"> -  SQL HAVING Clause </span></h1><br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLGROUPBYFunction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLPatIndex.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial -  SQL HAVING Clause </h2>
            <br />

            <div class="runtext15">

                The <b>HAVING</b> clause in SQL Server specifies that the SQL SELECT statement should only return rows where aggregate values meet the specified conditions.
                It was added to the SQL language because the <b>WHERE</b> keyword could not be used with aggregate functions. This clause operates only on  a group of records
                of a table and acts as a filter on it ie. we first use the the Group By clause to club the data together and 
                then we use the having clause to filter it.
                <br /><br />

                <h2 class="subheading">SQL HAVING Clause SYNTAX</h2> 
                <br />
                                       
                <div class="codehighlight">
                SELECT column_name, aggregate_function(column_name)<br />
                FROM table_name<br />
                WHERE column_name operator value<br />
                GROUP BY column_name<br />
                HAVING aggregate_function(column_name) operator value 
                <br />
                </div>
                <br />

                The 'Where' condition is not mandatory to be used in a 'Having' clause statement as shown in the example.
                <br /><br />

                <h2 class="subheading"> HAVING Clause Example</h2>
                <br />

                The <b>Products</b> table has the following records:
                <br /><br />

                <!-- Products Table -->
                <div id="divProductsTbl" runat="server"></div><br />
                
                Now suppose based on the above table you want to calculate average of all the ProductPrice which is >= 50 then you can do so by using 
                the following command:
                <br /><br />
                        
                <div class="codehighlight">
                    SELECT ProductName, SUM(ProductPrice)<br />
                    FROM Products<br />
                    GROUP BY ProductName<br />
                    HAVING AVG(ProductPrice) >= 50<br />
                </div>
                <br />

                <div id="divHAVINGClause" runat="server"></div>
                <br />
                    
                Note: All columns not featured in the aggregate functions has to be in the 'Group By' list. 
                <br /><br /> 
                <br />
                        
               
        </div>  <!-- closing runtext15 -->

        <div class="topic">
                <div class="Previous"><a class="topic" href="SQLGROUPBYFunction.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class="topic" href="SQLPatIndex.aspx">Next Chapter »</a></div>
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