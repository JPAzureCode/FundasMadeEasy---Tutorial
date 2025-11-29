<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLTop.aspx.cs" Inherits="SQLInteractiveFundas_SQLTop" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL TOP CLAUSE </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLTop.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLTop.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLTop.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLUnion.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLLike.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - TOP CLAUSE</h2>

            <br />
            <div class="runtext15">

                The &#39;TOP&#39; clause is used to get the top records in a query. It is 
                used to&nbsp;retrieve a single/multiple record(s) from a table based on the number you give. <br /><br />

                Here the 'Top' clause is executed on the 'Employees' table. <br /><br />              
        
                <h2 class="subheading">The TOP Clause</h2><br />

                The 'TOP' clause helps you retrieve data from a table. The Top clause is used 
                against a particular column. The retrieval of records will be based on that 
                column and by default it will be ascending. If you want to retrieve the records 
                by descending order you will need to add the desc in the Order By clause.  
                Normally it is used to filter out data from tables with large data and bring out a subset of it. 
                While bringing out a large amount of data, it can impact the performance of the server.<br /><br />

                <h2 class="subheading">SQL &#39;TOP&#39; Clause Syntax</h2><br />

                <div class="codehighlight">
                    Select TOP n column-3,column-1,column-2,... column-n  <br /> 
                    from table   <br />
                    order by column-3 desc                        
                    <br />
                </div> 
                <br />

                The 'Employees' tables contains the following columns and their respective data as shown below. <br /><br />

                <div id="divCommon" runat="server" ></div>
                <br />
                        
                <h2 class="subheading">The Top Clause Example</h2><br />

                To retrieve the 'Top' 7 salaries and arrange it from the max in a descending order from the 'Employees' table to 
                get the max value at the top. <br /><br />

               <div class="codehighlight">
                    Select Top 7 a.EmployeeID,a.EmployeeName,a.DateOfBirth,b.Designation, c.DeptName, salary   <br />
                    from Employees a, Designation b, Department c   <br />
                    where a.DeptID=c.DeptID and a.DesignationId=b.DesignationID order by Salary desc 
                </div> <br />    
               
                <div id="divEMPTbl" runat="server" ></div>                             
                <br />
        
            <br />

    </div>  <!-- closing runtext15 -->

    <div class= "topic">
            <div class="Previous"><a class= "topic" href="SQLUnion.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLLike.aspx">Next Chapter »</a></div>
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

