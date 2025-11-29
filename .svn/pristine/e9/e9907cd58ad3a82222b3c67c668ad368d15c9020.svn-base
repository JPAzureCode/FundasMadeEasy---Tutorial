<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLCreateTable.aspx.cs" Inherits="SQLInteractiveFundas_SQLCreateTable" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Create Table Statement </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLCreateTable.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
		
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLCreateTable.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLCreateTable.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLSelectInto.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLDrop.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Create Table</h2>

            <br />
            <div class="runtext15">
                 
                &#39;Create Table&#39; command creates a new table in your database. <br /><br />

                <h2 class="subheading">Create Table</h2>
                <br />

                The &#39;Create Table&#39; command creates the new table. Along with the table creation, the columns 
                and their datatypes and constraints are also created.<br /><br />

                <h2 class="subheading">SQL &#39;Create Table&#39; Syntax</h2> <br />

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
                <br /> 
              
                <h2 class="subheading">The Create Table Example</h2>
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
                             
                <br />
                Note: When creating the columns, the data type of the column must be given so that you know what datatype it hold  and 
                if it's a non integer, you need to specify the length of the column also. For a complete list of 
                datatypes of SQL Server 2008, see our <a href="http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLDatatypes.aspx">section link</a>.
                <br /> 
                <br />
                <br />
                               
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLSelectInto.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLDrop.aspx">Next Chapter »</a></div>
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
