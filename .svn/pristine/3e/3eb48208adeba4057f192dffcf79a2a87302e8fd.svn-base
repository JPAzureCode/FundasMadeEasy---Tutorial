<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLCOUNTFunction.aspx.cs" Inherits="SQLInteractiveFundas_SQLCOUNTFunction" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL COUNT Function </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLCOUNTFunction.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLCOUNTFunction.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLCOUNTFunction.aspx"));
            %>
		</div>

		<div id="main">			
		    <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		    %>
		    <div style="clear:both;"></div>

            <h1 class="mainheading"> SQL <span class="style_h1"> - COUNT Function</span></h1><br />

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLFunction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLSUMFunction.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - SQL COUNT Function</h2>
            <br />

            <div class="runtext15">
                The <b>COUNT</b> function is one the simplest function in SQL Server and very useful in counting the number of records which are expected 
                to be returned by a SELECT statement.
                <br /><br />

                <h2 class="subheading">SQL COUNT SYNTAX</h2> 
                <br />
                                       
                <div class="codehighlight">
                    Select COUNT(column_name) FROM tablename
                    <br />
                </div>
                <br />                      
        
                 Consider the <b>Products</b> table which has the following records:<br /><br />
                 
                 <!-- Products Table -->
                <div id="divProductsTbl" runat="server"> </div>
                <br />


                To count the total number of records in this table, the Count function can be used as shown below:
                <br /><br />              

                <div class="codehighlight">
                Select COUNT(*) as TotalNoOfRecords from Products;<br />
                </div>
                <br />

                <!-- Products Table COUNT -->
                <div id="divProductsTbl1" runat="server"> </div>
                <br />
                
                Similarly to count the number of records for a particular value in a column such as <b>Pen</b> 
                then it can be done as shown below:<br /><br />
                
                <div class="codehighlight">
                Select COUNT(*) as PenCount from Products
                Where ProductName= 'Pen';<br />
                </div>  
                <br />

                <!-- Products Table COUNT -->
                <div id="divProductsTbl2" runat="server"> </div><br />
                
                <b>Note:</b> Since all SQL queries are case insensitive, it does not make any difference if you give <b>PEN</b> or <b>Pen</b> 
                in the <b>Where</b> condition.
                <br /><br /> 
                <br />               
                               
        </div>  <!-- closing runtext15 -->

        <div class="topic">
        <div class="Previous"><a class="topic" href="SQLFunction.aspx">« Previous Chapter</a></div>
        <div class="movenext"><a class="topic" href="SQLMAXFunction.aspx">Next Chapter »</a></div>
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
