<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLNulls.aspx.cs" Inherits="SQLInteractiveFundas_SQLNulls" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Null Values </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLNulls.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLNulls.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLNulls.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLDates.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLIsNull.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Null Values</h2>

            <br />
            <div class="runtext15">
                Null value is an 'unknown' value in SQL Server. If a column has null value, It means that the data is either missing or unknown.
                <br /><br />      

                <h2 class="subheading">The Null Value </h2>
                <br />

                The &#39;Null&quot; value is different from an empty value(' '). An empty value cannot be considered as a NULL. Since 'Null'
                is unknown, any operation with null value will also return a null value. Also Null is not equal to Null. Since the default option
                for a column is null, you have to explicitly state that a column is not null when creating a table. To Handle a null situation
                we use the following functions.
                 
                <ul>
                <li> ISNull Function</li> 
                    <li>Coalesce Function</li>                                    
                </ul>

                INull function is covered in the next chapter and Coalesce is covered here.
                <br /><br />

              <%-- <h2 class="subheading">SQL Create Table Syntax with default null option</h2> <br />

                <br />
 
                         <div class="codehighlight">
                     CREATE Table tablename<br />
                     (
                        <br />column1 datatype,
                       <br /> column2 datatype,
                       <br /> column3 datatype,
                        <br />column4 datatype,
                        <br />column4 datatype,
                        .<br />
                        .<br />
                        .<br />
                        .<br />
                        .<br />
                        columnn datatype  <br />                   
                     ) 
                      
                        <br />
                        </div>
                <br /> --%>

                <h2 class="subheading">The Create Table example with default null option </h2>
                <br />

                <div class="codehighlight">
                   CREATE TABLE Employees <br /> 
                   ( <br /> 
	                EmployeeID smallint NOT NULL, <br /> 
	                EmployeeName nvarchar(50) NOT NULL, <br /> 
	                DateOfBirth smalldatetime NOT NULL, <br /> 
	                DesignationID smallint NULL, <br /> 
	                DeptID smallint NULL, <br /> 
	                PhoneNo nvarchar(12) NULL, <br /> 
	                City nvarchar(50) NOT NULL, <br /> 
	                Salary decimal(5, 2) NULL 
                        <br />
                        )
                 </div>                    
                 </br>

                In the above columns, it can be seen that DesignationID, PhoneNo and salary columns are optional columns. 
                That means that they can contain null values. So when the query is run on the 'Employees' table, it returns the rows
                of records as shown below along with the null values that have not been entered.
                <br /><br />

                The below query displays all the columns and data from the 'EMPLOYEES' 
                table.
                <br /><br />
                           
                <div class="codehighlight">
                    Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,PhoneNo  <br />from 
                    Employees
                </div> 
                <br /> 
                                 
                <div id="divEmpTBL" runat="server" ></div>
                <br />       
                <br />


        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLDates.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLIsNull.aspx">Next Chapter »</a></div>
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

