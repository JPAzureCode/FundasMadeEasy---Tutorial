<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="SQLExampleUpdate.aspx.cs" Inherits="SQLExampleUpdate" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Update Statement in Interactive SQL</title>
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
        //Response.Write(objSQLFundasCommon.FundasTopBanner());        
        Response.Write(objSQLFundasCommon.FundasTopBannerAfterLogin("LearnerID", "http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLExampleUpdate.aspx"));  
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>

	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
<%--            <h2 class="left"><font size="4"><b><span class="leftheader">Interactive </span> SQL</font></b></h2>
            <a target="_top" href="SQLExampleInsert.aspx"><div class="demolinkshighligted">Insert SQL Demo</div> </a>
            <a target="_top" href="SQLExampleUpdate.aspx"><div class="demolinksleftdiv">Update SQL Demo</div> </a>
            <a target="_top" href="SQLExampleSelect.aspx"><div class="demolinksleftdiv">Select SQL Demo</div> </a>
            <a target="_top" href="SQLExampleDelete.aspx"><div class="demolinksleftdiv">Delete SQL Demo</div> </a>

            <br />
            <a target="_top" href="SQLInteractiveFundas/LoginTutorial.aspx"><div class="demolinksleftdiv">Programmer Level <br />SQL Demo</div> </a><br>
--%>

            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLExampleUpdate.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLExampleUpdate.aspx"));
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


            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLExampleInsert.aspx">Insert SQL « Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLExampleSelect.aspx">Next Chapter » Select SQL</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Update SQL Statement </h2>

                <br />
                <div class="runtext15">
                    <%--Shown below is some simple SQL, giving you the feel of Interactive SQL.<br />--%>

                    It is expected that you have visited the Insert Statement Example and Inserted some data into the Employee Table.<br /><br />  

                    <%--You can write your own UPDATE SQL statements for the Employee Table .<br /><br />--%>

                    Use the Text Editor below to write UPDATE SQL statements and have a good learning experience.                          
                    

                    <%--You are expected to copy and paste the SQL Statements in the Text Area and execute.<br />
                    The result can be seen in the Grid Below.<br /><br />--%>

                    <%--You can write SQL UPDATE statements for the Employee Table and have a good learning experience.--%>
        
                <%
                    //Response.Write(objSQLFundasCommon.RegisterHTML());  
                %>
                        <br /><br />
                        <h2  class="subheading">SQL UPDATE Statement</h2>
                        <br />

                        The UPDATE statement is used to modify the record(s) of the Database Table, based on the given conditions.
                        <br /><br />

                        <h2  class="subheading">    SQL UPDATE Syntax</h2> 
                        <br />

                        <div class="codehighlight">
                            UPDATE table_name <br />
                            SET column1=value1, column2=value2...<br />
                            WHERE column1= value1 and Column2 = value2 ...<br />
                        </div>

                        <br />
                        Note: The WHERE clause in the UPDATE syntax, specifies which record or records that should be modified. 
                        When you are executing an update statement and happen to omit the WHERE clause, all records will be modified.
                        <br /><br />

                        <%--<asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>--%>

                    <h2 class="subheading">The Update Statement Example</h2>
                    <br />

                    The 'Employees' tables contains the following columns and their respective data type as shown below. <br /><br />

                            <table border="0"><tr valign="bottom" ><td><h2 class="subheading">Table Name :</h2></td><td class="runtext14" ><%= Session["strTBLName"].ToString() %> </td></tr></table>
                
                            <table border="1" cellpadding="5" width="50%" style="border-color: #086D9C; border-collapse:collapse;">
                                <tr>
                                    <td class="tableheader">Column Name</td>
                                    <td class="tableheader">Data Type</td>
                                    <td class="tableheader">&nbsp;</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">EmployeeID (PK)</td>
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
                         Update <%= Session["strTBLName"].ToString() %>  <br />set FirstName='Danny', LastName='Brown', DateofBirth='3-Feb-1992'
                                           <br />  where EmployeeID = 'Emp001';
                         </div>

                         <div class="codehighlight">
                         Update <%= Session["strTBLName"].ToString() %>  <br /> set FirstName='James', LastName='Robert', DateofBirth='3-Jan-1986'
                                           <br />  where EmployeeID = 'Emp002';
                         </div>

                         <div class="codehighlight">
                         Update <%= Session["strTBLName"].ToString() %>  <br />set FirstName='David',  LastName='Moore', DateofBirth='3-Feb-1994'
                                            <br /> where EmployeeID = 'Emp003';
                         </div>

                         <br />
                        <h2 class="subheading">Execute :</h2>
                                          

                                <asp:TextBox ID="txtSQLUpdate" runat="server" TextMode="MultiLine" Columns="90"  class="sqlinputbox"
                                    Rows="10"></asp:TextBox>
                                            <br /><br />

                                <asp:Button ID="btnSubmitData" runat="server" Text="View Result" onclick="btnSubmitData_Click"
                                     /> &nbsp;&nbsp;&nbsp;&nbsp;
                               <br /><br />

                              <h2 id="h2" class="subheading" runat="server">Current status of Table:</h2>
                               <div runat="server" id="divGridViewResult"></div><br />

                      

                </div>
                
            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLExampleInsert.aspx">Insert SQL « Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLExampleSelect.aspx">Next Chapter » Select SQL</a></div>
            </div>
            <br />
			
			
			<!-- SmallPS -->
			<!--
			<div id="div-gpt-ad-1343810007679-4" style="width:720px;margin-left:auto;margin-right:auto;">
			</div> -->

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