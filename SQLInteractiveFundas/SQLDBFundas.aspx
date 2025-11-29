<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLDBFundas.aspx.cs" Inherits="SQLInteractiveFundas_SQLDBFundas" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Distinct Statement in Interactive SQL</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner(""));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
		<!-- Ads -->
		<%
		    //Top Middle Row 3 AD's    
            Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		%>
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLDBFundas.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLDBFundas.aspx"));
            %>
		</div>

		<div id="main">			
            <h1 class="mainheading">Learn From <span class="style_h1"> - Interactive SQL</span></h1><br />
            <!-- Error message from other pages -->

            <br />
            <div class= "topic">
            <div class="Previous"><a class= "topic" href="#">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="#">Next Chapter » Update SQL</a></div>
            </div>

            <h2 class="subheading">SQL Tutorial - Database Fundamentals</h2>

            <br />
            <div class="runtext15">
                 <h2 class="subheading"> What is a database?</h2><br /><br />
                A database is a store that holds data in an organized way. 
                For example when we go grocery shopping to the supermarket, all the products 
                available in the store are kept in an organized manner. Vegetables and fruits 
                are kept in a separate section, frozen meats are kept in the cold staorage 
                section, spoons and plates in the kitcheware section, milk, cheese and 
                butter are kept in the dairy section. This makes it easy to find and you need 
                not search the whole store to find just one thing. You can go straight to that 
                section and get what you came for. Now imagine the supermarket as a database, 
                the various&nbsp; sections as tables and data as the items. Data is stored in 
                tables which reside in a database.<br /><br />
                 <h2 class="subheading"> What is a table?</h2><br /><br />
                A table is a structure that contains data in an organized 
                manner. The table consists of columns which hold a single piece of data in each of 
                them. A single row of such columns is called a record. Each row of data(record) 
                pertans to a single employee. For example,&nbsp;if we 
                want to keep the information of all employees in an organization in a table as 
                shown below, we need to create a table to hold the data.<br /><br />

                <div id="divCustTbl" runat="server" ></div>
        
                <br /><br />
                To create a table to hold this type of data, you need to define the columns in 
                the table. The type of data a column will hold is known as datatype. Each table can hold thousanads of such records. 

                <br />
 
                <br /> 
                The
                'Employees' tables contains the following columns and their respective data type as shown 
                below. A data type is a classification of the type of data that a column can hold. 
                The last column states that the column can be empty or not. If denoted as &quot;Not 
                Null&quot;, it means that if you insert a record into that table, you have to enter a 
                value matching that data type.If not entered, then an error is thrown.<br /><br />
                         <table border="0"><tr valign="bottom" ><td><h2>Table Name :</h2></td><td class="runtext14" >
                             Employees</td></tr></table>
                         </br> 
                
                            <table border="1" cellpadding="5" width="50%" >
                                <tr>
                                    <td class="tableheader">Column Name</td>
                                    <td class="tableheader">Data Type</td>
                                    <td class="tableheader">&nbsp;</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">EmployeeID</td>
                                    <td class="tablerows">smallint</td>
                                    <td class="tablerows">Not Null</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">EmployeeName</td>
                                    <td class="tablerows">varchar(50)</td>
                                    <td class="tablerows">Not Null</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">DateOfBirth</td>
                                    <td class="tablerows">smalldatetime</td>
                                    <td class="tablerows">Not Null</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">DesignationID</td>
                                    <td class="tablerows">smallint</td>
                                    <td class="tablerows">Allows Null</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">DeptID</td>
                                    <td class="tablerows">smallint(50)</td>
                                    <td class="tablerows">Allows Null</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">PhoneNo</td>
                                    <td class="tablerows">nchar(10)</td>
                                    <td class="tablerows">Allows Null</td>
                                </tr>
                            </table>
                            </br>
                          <br />
                            A "database management system" (DBMS) is a group of computer software tools providing the interface between users and a database or databases. They allow you to query, interface with the database etc. Examples are Microsoft's SQL Server 2x, Oracle, DB2, Informix etc.
                           
                             
                       <br />
                    

                
        
            <br />
            
        
           <h2 class="subheading">SQL Distinct Example</h2>
                <br />
                

               
    </div>  <!-- closing runtext15 -->

    <div class= "topic">
    <div class="Previous"><a class= "topic" href="#">« Previous Chapter</a></div>
    <div class="movenext"><a class= "topic" href="SQLExampleUpdate.aspx">Next Chapter » Update SQL</a></div>
    </div>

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
