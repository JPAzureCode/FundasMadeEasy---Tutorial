<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLCheckConstraint.aspx.cs" Inherits="SQLInteractiveFundas_SQLCheckConstraint" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Check Constraint</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLCheckConstraint.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLCheckConstraint.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLCheckConstraint.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLForeignKeyConstraint.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLDefaultConstraint.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Check Constraint</h2>

            <br />
            <div class="runtext15">
                 
                &#39;Check Constraint&#39; is used to check for a rule being enforced on one or more columns in a table. <br /><br />

                <h2 class="subheading">Check Constraint</h2>
                <br />

                The &#39;Check Constraint&#39;  used to restrict the values being entered in a column. Say for example you can use this 
                constraint to ensure in a gender column, the values being entered is either 'M' or 'F'.
                Any other value being entered will prevent the whole record from being entered into the table. <br /><br />

                <h2 class="subheading">SQL &#39;Check Constraint&#39; Syntax</h2> <br />

                <div class="codehighlight">
                 CREATE Table tablename<br />
                     (<br />
                        column1 datatype   PRIMARY KEY,<br />
                        column2 datatype,<br />
                        column3 datatype,<br />
                        column4 datatype,<br /> 
                        .<br />
                        .<br />
                        .<br />
                        columnn datatype    <br /> 
                        CONSTRAINT constraintname CHECK (columnname and condition)                
                     ) 
                     <br />
                       
                </div> 

                <br />
                The above method of creating a table creates an 'Check' constraint on column at the table level 
                is shown. <br />
                <br /> 
              
                <h2 class="subheading">The Check Constraint Example</h2><br />
                                     
                <div class="codehighlight">
                   CREATE TABLE Employees <br /> 
                   ( <br /> 
	                EmployeeID smallint PRIMARY KEY, <br /> 
	                EmployeeName nvarchar(50) NOT NULL, <br /> 
	                DateOfBirth smalldatetime NOT NULL, <br /> 
	                DesignationID smallint NULL, <br /> 
	                DeptID smallint NULL, <br /> 
	                PhoneNo nvarchar(12) NULL, <br /> 
	                City nvarchar(50) NOT NULL, <br /> 
	                  Salary decimal(5, 2) CHECK (Salary >= 450)<br /> 
                      )
                  <br />
                  </div>                    
                             
                <br />
                Note: When creating the columns, the data type of the column must be given so that you know what datatype it holds.
                If it's a non integer, you need to specify the length of the column also. Here we are ensuring that when a new employee is being added or an 
                existing employee's record is being updated, their salary will be >= $450.
                <br /> 
                <br /><br />              
               
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLForeignKeyConstraint.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLDefaultConstraint.aspx">Next Chapter »</a></div>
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