<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLIdentity.aspx.cs" Inherits="SQLInteractiveFundas_SQLIdentity" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Identity Increment Option</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLIdentity.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLIdentity.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLIdentity.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLCreateIndex.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLViews.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Identity Increment Option</h2>

            <br />
            <div class="runtext15">
                The &#39;Identity Increment &#39; property&nbsp;is used to insert a new row of data in a column in a sequential manner.<br />
                <br />  
        
                <h2 class="subheading">The Identity Increment </h2>
                <br />
                The &#39;Identity Increment &quot; option helps in uniquely identifying each row of data in a table. Normally in a table we would have 
                identified a column as a primary key.  To satisfy this condition in 'Employees' table, we create the 'EmployeeID' column to hold this value.
                To achieve this purpose, this column will contain the unique values and it can’t contains the NULL or empty values or duplicate values. 
               So each time we enter a new record, we have to remember & enter a new number to uniquely identify this row. Sometimes this 
               method is error prone and we could end up entering a duplicate value and the record will not get saved. To ease this 
               issue, we have the 'Identity' Property in SQL Server. This is an inherent property of SQL Server wherein the server 
               itself will remember the last number inserted and increment it by 1 whenever a new record is being added.<br /><br />

                <h2 class="subheading">SQL Identity Increment Syntax</h2>
                <br />
 
                <div class="codehighlight">
                     CREATE Table tablename
                     (
                        column1 datatype Identity (1, 1) NOT NULL,
                        column2 datatype,
                        column3 datatype,
                        column4 datatype,
                        .
                        .
                        .
                        columnn datatype                     
                     ) 
                        <br />              
                </div>
                <br />

                The above example shows that column1 is an identity column which starts with value 1 and increments by 1 also. 
                <br /><br /> 

                <h2 class="subheading">The Identity Increment Example</h2>
                <br />

                You can add the identity specification property as shown below while creating a table.
                <br /><br />
                       
                <div class="codehighlight">
                        CREATE TABLE Employees <br /> 
                   ( <br /> 
	                EmployeeID smallint Identity (1,1) NOT NULL, <br /> 
	                EmployeeName nvarchar(50) NOT NULL, <br /> 
	                DateOfBirth smalldatetime NOT NULL, <br /> 
	                DesignationID smallint NULL, <br /> 
	                DeptID smallint NULL, <br /> 
	                PhoneNo nvarchar(12) NULL, <br /> 
	                City nvarchar(50) NOT NULL, <br /> 
	                Salary decimal(5, 2) NULL );
               </div>                     
               <br /><br />
            
                      
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLCreateIndex.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLViews.aspx">Next Chapter »</a></div>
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
