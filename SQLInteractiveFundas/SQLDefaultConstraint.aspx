<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLDefaultConstraint.aspx.cs" Inherits="SQLInteractiveFundas_SQLDefaultConstraint" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Default Constraint</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLDefaultConstraint.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLDefaultConstraint.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLDefaultConstraint.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLCheckConstraint.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLCreateIndex.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Default Constraint</h2>

            <br />
            <div class="runtext15">
                 
                &#39;Default Constraint&#39; is used to insert a default value in one or more columns in a table 
                during insertion if no specific value has been given. <br /><br />

                <h2 class="subheading">Default Constraint</h2>
                <br />

                The &#39;Default Constraint&#39;  is normally used to enter system generated values like current date, standard discount rate for your 
                customers when not explicitly given etc. <br /><br />

                <h2 class="subheading">SQL &#39;Default Constraint&#39; Syntax</h2> 
                <br />

                <div class="codehighlight">
                 CREATE Table tablename<br />
                     (<br />
                        column1 datatype   PRIMARY KEY,<br />
                        column2 datatype,<br />
                        column3 datatype DEFAULT GETDATE(),<br />
                        column4 datatype,<br /> 
                        .<br />
                        .<br />
                        .<br />
                        columnn datatype    <br /> 
                                   
                     ) 
                      <br />
                 </div> 
                <br />

                The above method of creating a table creates an 'Default' constraint on column is shown.
                <br />  <br />
              
                <h2 class="subheading">The Default Constraint Example</h2>
                <br />
                   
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
	                Salary decimal(5, 2) DEFAULT 450.00 <br /> 
                      )
                        <br />
                 </div>                    
                             
                <br />
                Note: When creating the columns, the data type of the column must be given so that you know what datatype it holds.
                If it's a non integer, you need to specify the length of the column also. Here we are ensuring that when the salary column 
                doesnt have a specific value while being inserted, it will default to $450.
                <br /> 
                <br /><br />
                               
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLCheckConstraint.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLCreateIndex.aspx">Next Chapter »</a></div>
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
