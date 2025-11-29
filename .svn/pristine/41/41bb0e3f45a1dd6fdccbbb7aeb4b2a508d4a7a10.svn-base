<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLIn.aspx.cs" Inherits="SQLInteractiveFundas_SQLIn" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL IN Statement </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLIn.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLIn.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLIn.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLWildCard.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLBetween.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - In Clause</h2>

            <br />
            <div class="runtext15">
                The &#39;IN&#39; clause is used to get a definite resultset according to the where condition given in a query.  <br />
                <br />

                <h2 class="subheading">The In clause</h2>
                <br />

                The &#39;IN &#39; clause helps you to search for one or more records from a table based on a specified set of values 
                to be present in a particular column.<br /><br />

                <h2 class="subheading">SQL &#39;IN&#39; Clause Syntax</h2> 
                <br />

                <%--<div id="divCommon" runat="server" ></div>
                --%>
 
                <div class="codehighlight">
                    Select column-3,column-1,column-2,... column-n <br />
                    from table <br />
                    where column3 in (value1, value2, value3.....valuen)<br />
                </div> 
                <br /> 

                <h2 class="subheading">The In operator Example</h2><br />

                The 'Employees' tables contains their respective data as shown 
                below. <br />
                </br>

                <div id="divEMPTbl" runat="server" ></div> 
                <br />

                <div class="codehighlight">
                    Select EmployeeID,EmployeeName,DateOfBirth,city, Salary<br /> 
                    from Employees<br /> 
                    where City in ('San Francisco', 'Salt Lake City', 'Long Island')
                </div> 
                <br />

                The 'IN' clause retrieves all the neccessary records from the 'Employees' table for employees
                who are in cities  'San Francisco', 'Salt Lake City', 'Long Island', as shown below.<br /> <br /> 

                <div id="divInTBL" runat="server" ></div>     
                <br />
               
            <br /> 
        
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLWildCard.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLBetween.aspx">Next Chapter »</a></div>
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

