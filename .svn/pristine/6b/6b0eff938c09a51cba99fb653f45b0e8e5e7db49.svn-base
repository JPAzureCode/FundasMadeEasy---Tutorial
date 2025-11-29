<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLJoins.aspx.cs" Inherits="SQLInteractiveFundas_SQLJoins" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL CROSS Join Statement </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLJoins.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLJoins.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLJoins.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLDataTypes.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLInnerJoin.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Joins</h2>

            <br />
            <div class="runtext15">
                 
                &#39;Joins&#39;  are used to get data from two or more tables which are joined on a certain relationship 
                between specified columns present in the tables being queried.   <br />

               <ul>
                    <li>Cross Join</li>
                    <li>Inner Join</li>
                    <li>Outer Join</li>
                    <li>Left Outer Join</li>
                    <li>Right Outer Join</li>
                    <li>Full Outer Join</li>
                    <li>Self Join</li>
               </ul>
              
        
                <h2 class="subheading">SQL Cross Join </h2><br />
                The &#39;SQL Joins &#39; are cartesian products that join everything to everything ie. each row of table A is joined to each row of table B. 
                So if table A has 5 rows of data and table B has 6 rows of data, then you get a cartesian product of 5x6= 30 rows of data. So you can see why 
                this is a very dangerous join to run against large tables. <br /><br />
                               
                <h2 class="subheading">SQL &#39;Cross Join&#39; Syntax</h2> 
                  <div id="divCommon" runat="server" ></div>
                <br />
 
                        <div class="codehighlight">
                      Select column-1,column-2,column-3,... column-n  <br />from tableA  <br />CROSS JOIN tableB 
                        <br />
                        </div> 
                <br /> 
                <h2 class="subheading">The Cross Join Example</h2><br />

                The
                'Employees' table contains their respective data as shown 
                below. <br />
                       
                            <br />
                            <div id="divEMPTbl" runat="server" ></div> <br />  
                             
                       
                    <%--<br /> <br /><div class="codehighlight">
                   Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City,Salary  <br />from Employees</div> <br /> --%>                      
                   
                   <br />
               The
                'Department' table contains the following columns and their respective data type as shown 
                above. <br />
                       
                            <br />
                            <div id="divDeptTbl" runat="server" ></div> <br />  
                             
                      
               Note : In a Cross Join, the where clause is absent. If present, it then functions like a Inner Join which we will discuss in the following chapters.
                We will be using an alias name as there are two tables being used here and they both have a common column.
            <br />  <br /> 
                          
                       <div class="codehighlight">
                      Select A.EmployeeID,A.EmployeeName,A.DateOfBirth,A.DesignationID,A.City,<br />
                      A.Salary ,B.DeptID,B.DeptName  <br />
                      from Employees A  <br />
                      Cross join Department B
                        <br />
                        </div> 
                        <br />
                       
                            <div id="divCrossTbl" runat="server" ></div> <br />  
                             
                       <br />
                       Note: Since there are 10 records in the Employees table and 6 records in the Department table, it combines to form 60 records in this case.
                <br /> 
                      <br />
                

               
    </div>  <!-- closing runtext15 -->

    <div class= "topic">
            <div class="Previous"><a class= "topic" href="SQLDataTypes.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLInnerJoin.aspx">Next Chapter »</a></div>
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
