<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLForeignKeyConstraint.aspx.cs" Inherits="SQLInteractiveFundas_SQLForeignKeyConstraint" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Foreign Key Constraint</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLForeignKeyConstraint.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLForeignKeyConstraint.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLForeignKeyConstraint.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLPrimaryKeyConstraint.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLCheckConstraint.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Foreign Key Constraint</h2>

            <br />
            <div class="runtext15">
                 
                &#39;Foreign Key Constraint&#39; is used on a column to establish a relationship that exists between that column in a table and another 
                column in a different table. <br /><br />

                <h2 class="subheading">Foreign Key Constraint</h2>
                <br />

                The &#39;Foreign Key Constraint&#39; establishes that there is a relationship between two tables. The 'Foreign Key' of one 
                    table points to a 'Primary Key' of another table. It protects the integrity of the foreign key table by allowing insertion of 
                    data into the foreign key column unless it is one of the data that is present in the primary key table.<br /><br />

                <h2 class="subheading">SQL &#39;Foreign Key Constraint&#39; Syntax</h2> <br /><br />

                <div class="codehighlight">
                 CREATE Table tablenameB<br />
                     (<br />
                        column1 datatype   PRIMARY KEY,<br />
                        column2 datatype,<br />
                        column3 datatype,<br />
                        column4 datatyp FOREIGN KEY REFERENCES tablenameA(column1) ON DELETE Cascade, <br />
                        .<br />
                        .<br />
                        .<br />
                        columnn datatype    <br />                     
                     ) 
                      <br />
                 </div> 

                <br />
                The above method of creating a table creates an 'Foreign Key' constraint on column4 at the column level. It references the primary key
                column - column1 of another table as given above. The 'On Delete Cascade' clause means that if the primary key record on say 
                tableA is deleted, all the corresponding records in this tableB that has the primary key of tableA will also be deleted. 
                You can change the action of the 'On Delete' to either 'No Action', 'Set Null', 'Set Default' instead of 'Cascade' based on your requirements.
                <br /><br /> 

                <h2 class="subheading">The Foreign Key Constraint Example</h2>
                <br />
                          
                <div class="codehighlight">
                    CREATE TABLE Department <br /> 
                    ( <br /> 
                    DeptID smallint PRIMARY KEY, <br /> 
                    DeptName nvarchar(50) NOT NULL, <br />	
                    ) <br />                
                </div> 
                                    
                <br />Above is the 'Department' table.
                <br /><br /> 
                          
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
	                Salary decimal(5, 2) NULL <br />
                    )
                  <br />
                 </div>                    
                            
                 <br />Above is the 'Employees' table.  
                 <br />

                       <p>
                       Note:  Let us assume that there can be no employees without a department existing 
                       before. So the 'Department' table is the main table or master table and since every employee has to belong to
                        some department, the 'Employees' table becomes the child table as it cannot exist without department table.
                      So when we create an employee, he/she has to belong to a department defined in the department table. Therefore we 
                      make 'DeptID' in the 'Employees' table as a 'Foreign Key' to the 'DeptID' in the 'Department' table which acts as a 
                      primary key for the 'Department' table. So if we add an employee into the 'Employee' table, we have to ensure that 
                      he/she is assigned to a 'DeptID' that exists on the 'Department' table. Also if we remove a department from the
                       'Department' table, all the employees under that 'DeptID' will be affected. In such cases based on the action 
                       chosen against the foreign key, the changes will be effected.
                       </p>
                    <br /><br />                
               
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLPrimaryKeyConstraint.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLCheckConstraint.aspx">Next Chapter »</a></div>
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
