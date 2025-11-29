<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="SQLExampleInsert.aspx.cs" Inherits="SQLExampleInsert" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Insert Statement in Interactive SQL</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBannerAfterLogin("LearnerID", "http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLExampleInsert.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
		<%--<div style="clear:both;"></div>--%>
		
		<div id="leftTutLinks">
<%--            <h2 class="left"><font size="4"><b><span class="left_h2">Interactive </span> SQL</font></b></h2>
            <a target="_top" href="SQLExampleInsert.aspx"><div class="demolinkshighligted">Insert SQL Demo</div> </a>
            <a target="_top" href="SQLExampleUpdate.aspx"><div class="demolinksleftdiv">Update SQL Demo</div> </a>
            <a target="_top" href="SQLExampleSelect.aspx"><div class="demolinksleftdiv">Select SQL Demo</div> </a>
            <a target="_top" href="SQLExampleDelete.aspx"><div class="demolinksleftdiv">Delete SQL Demo</div> </a>

            <br />
            <a target="_top" href="SQLInteractiveFundas/LoginTutorial.aspx"><div class="demolinksleftdiv">Programmer Level <br />SQL Demo</div> </a><br>
--%>

            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLExampleInsert.aspx",""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLExampleInsert.aspx"));
            %>
		</div>

		<div id="main">
        
            <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		    %>
			
            <h1 class="mainheading">Learn From <span class="style_h1"> - Interactive SQL</span></h1><br />
            <!-- Error message from other pages -->

            <table border="0" runat="server" id="tbl1">
                <tr>
                    <td>
                    <div class="highlightregister">
                    <asp:Label ID="lblMessage" runat="server" Text="" Font-Bold="True" Font-Size="Medium" ForeColor="#FF3300"></asp:Label>
                    </div> 
                    </td>
                </tr>
            </table>
            

            <div class="topic">
            <div class="Previous"><a class="topic" href="http://www.fundasmadeeasy.com/Default.aspx">Home « Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLExampleUpdate.aspx">Next Chapter » Update SQL</a></div>
            </div>
            <br />

            <h2  class="subheading">SQL Tutorial - Insert SQL Statement</h2>

            <br />
            <div class="runtext15">
                <%--Shown below is some simple SQL, giving you the feel of Interactive SQL.<br />
                <br />--%>
        
                <%--The Page Loads with a New Employee Table.--%> You can write your own Insert SQL statements for this Employee Table.<br /><br />
                <%--Here you can learn SQL DML Statements "Insert", "Update", "Select" and "Delete".</br>
                <br />--%>

               <%-- Here all the SQL Statements are executed on the same Employee Table.<br /><br />--%>

                <%--You are expected to copy and paste the SQL Statements in the Text Area and execute.<br />
                The result can be seen in the Grid Below.<br /><br /> --%>   
                
                Use the Text Editor below to write Insert SQL statements and have a good learning experience.
        
                <%
                    //Response.Write(objSQLFundasCommon.RegisterHTML());  
                %>        
                <br /><br />
                <h2 class="subheading"">The INSERT INTO Statement</h2>
                <br />

                The INSERT INTO statement is used to insert a new record(s) into the database tables. <br /><br />
                .
                <h2 class="subheading">SQL INSERT INTO Syntax</h2> <br />

                INSERT INTO statement is done in two ways. <br /><br />

                The first method is done by giving only the values of columns, the column names are not used.<br /> <br />
                Note: Values of the columns need to be specified in the same order as in the Database Table and must also be of the same datatype.<br /><br />
 
                        <div class="codehighlight">
                        INSERT INTO table_name<br />
                        VALUES (value1, value2...)
                        <br />
                        </div> 
                <br /> 

                The second method of doing it is by giving both the column names and the values.<br /><br />
                Note: Here the columns of the Table can be specified in any order provided the values are in the same order.<br /><br />
                    <div class="codehighlight">
                INSERT INTO table_name (column1, column2, column3,...)<br />
                VALUES (value1, value2, value3,...)</div> <br /><br />
                        
                <h2 class="subheading">SQL INSERT INTO Example</h2>
                <br />

                The 'Employees' tables contains the following columns and their respective data type as shown below. <br /><br />

                <table border="0"><tr valign="bottom" ><td><h2 class="subheading">Table Name :</h2></td><td class="runtext14" ><%= Session["strTBLName"].ToString() %> </td></tr></table>
                
                <table border="1"  cellpadding="5" width="50%" style="border-color: #086D9C; border-collapse:collapse;">
                    <tr>
                        <td class="tableheader">Column Name</td>
                        <td class="tableheader">Data Type</td>
                        <td class="tableheader">&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="tablerows">EmployeeID (PK) </td>
                        <td class="tablerows">varchar(50)</td>
                        <td class="tablerows">Not Null</td>
                    </tr>
                    <tr>
                        <td class="tablerows">FirstName</td>
                        <td class="tablerows">varchar(50)</td>
                        <td class="tablerows">Not Null</td>
                    </tr>
                    <tr>
                        <td class="tablerows">LastName</td>
                        <td class="tablerows">varchar(50)</td>
                        <td class="tablerows">Not Null</td>
                    </tr>
                    <tr>
                        <td class="tablerows">DateOfBirth</td>
                        <td class="tablerows">datetime</td>
                        <td class="tablerows">Allows Null</td>
                    </tr>
                    <tr>
                        <td class="tablerows">Qualification</td>
                        <td class="tablerows">varchar(50)</td>
                        <td class="tablerows">Allows Null</td>
                    </tr>
                    <tr>
                        <td class="tablerows">Country</td>
                        <td class="tablerows">varchar(50)</td>
                        <td class="tablerows">Allows Null</td>
                    </tr>
                </table>
                <br />

            <h2 id="h1" class="subheading" runat="server">Data in the Table:</h2>
            <div runat="server" id="divEmpData"></div><br /><br />

            EmployeeID is the Primary Key(PK). 
            <br /><br />
            
            <b>Type or Copy the SQL Query shown below into the text editor and click the "View Result" button, to see the result. </b> 
            <br /><br />

           <div class="codehighlight">
           Insert into <%= Session["strTBLName"].ToString() %> (EmployeeID, FirstName, LastName, DateOfBirth, Qualification,Country) <br />
               values  ('Emp001','Smith','Jhon','2-Apr-1992','Bachelors of Engg','USA');
           </div>
           
           <div class="codehighlight">
            Insert into <%= Session["strTBLName"].ToString() %> (EmployeeID, FirstName, LastName, DateOfBirth, Qualification,Country) <br />
               values  ('Emp002','George','Simpson','4-Mar-1984','Bachelors of science','USA');</td>
            </div> 

            <div class="codehighlight">
            Insert into <%= Session["strTBLName"].ToString() %> (EmployeeID, FirstName, LastName, DateOfBirth, Qualification,Country) <br />
               values  ('Emp003','Arnold','Roger','7-Jun-1991','Bachelors of science','India');
            </div> 

            <br />
            <h2 class="subheading">Execute :</h2>

            <asp:TextBox ID="txtSQLInsert" runat="server" TextMode="MultiLine" Columns="90" class="sqlinputbox"
                        Rows="10"></asp:TextBox>
                <br /><br />
             <asp:Button ID="btnSubmit" runat="server" Text="View Result" 
                        onclick="btnSubmit_Click" /> &nbsp;&nbsp;&nbsp;&nbsp;        
                <br /><br />

                <h2 id="h2" class="subheading" runat="server">Current status of Table:</h2>
                <div runat="server" id="divGridViewResult"></div><br />
               
    </div>

    <div class="topic">
        <div class="Previous"><a class="topic" href="http://www.fundasmadeeasy.com/Default.aspx">Home « Previous Chapter</a></div>
        <div class="movenext"><a class="topic" href="SQLExampleUpdate.aspx">Next Chapter » Update SQL</a></div>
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