<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLDistinct.aspx.cs" Inherits="SQLInteractiveFundas_SQLDistinct" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Distinct Statement </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLDistinct.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLDistinct.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLDistinct.aspx"));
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

            <div class= "topic">
            <div class="Previous"><a class= "topic" href="SQLDelete.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLWhere.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Distinct SQL Statement</h2>

            <br />
            <div class="runtext15">
                It is expected that you have visited the 'Select' statement examples and have a basic understanding of T-SQL.
                <br /><br />
               Here the 'DISTINCT' statements is executed on the 'Customers' table.<br /><br /> 
                <h2 class="subheading">The Distinct Statement</h2>
                <br />               The 'DISTINCT' statement is used to remove duplicate records or rows from a 'SELECT' statement call.
                        For example, if you want to see the various cities that your customers are from, 
                        but without repeating the cities, you can use the 'distinct' clause in your&nbsp; 
                        'SELECT' statement. The DISTINCT clause can be used with SELECT statements only.<br /><br />
                <h2 class="subheading">SQL Distinct Syntax</h2> 

                <br />
 
                        <div class="codehighlight">
                        Select Distinct column_name FROM table_name 
                        <br />
                        </div> 
                <br /> 
                <h2 class="subheading">The Distinct Statement Example</h2>
               <br />

                         <table border="0"><tr valign="bottom" ><td><h2 class="subheading">Table Name :</h2></td><td class="runtext14" >Customers</td></tr></table>
                             <div id="divCustTbl" runat="server" ></div>
                       <br />

                        The
                Select * from Customers displays all the columns and data in them from the 
                CUSTOMERS table. As you can see some of the city names are repeated as shown 
                above.<br /><br />

                    <div class="codehighlight">
                Select Distinct City from Customers</div> <br /> 
                
                             The above 
                Distinct statement removes the repeating data&nbsp;and displays only the first 
                occurence of the city name in this case.<br /><br />

                    <div id="divOrdersTBL" runat="server" ></div>
                <br />

                
        
            <br />
            

               
    </div>  <!-- closing runtext15 -->

    <div class= "topic">
            <div class="Previous"><a class= "topic" href="SQLDelete.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLWhere.aspx">Next Chapter »</a></div>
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
