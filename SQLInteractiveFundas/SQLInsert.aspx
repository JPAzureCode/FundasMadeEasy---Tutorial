<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLInsert.aspx.cs" Inherits="SQLInteractiveFundas_SQLInsert" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Insert Statement</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLInsert.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLInsert.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLInsert.aspx"));
            %>
		</div>

		<div id="main">			
         
		    <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		    %>

            <div style="clear:both"></div>
            <br />

            <div class= "topic">
            <div class="Previous"><a class= "topic" href="SQLSelect.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLUpdate.aspx">Next Chapter » </a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - insert into Statement</h2>

            <br />
            <div class="runtext15">
                The 
                &#39;INSERT INTO&#39; statement is a DML statement. It is 
                used to&nbsp;add a single/multiple record(s) into a table. <br /><br />
               Here the 'INSERT 
                INTO' statement is executed on the 'Employees' table. <br /><br /> 
                    
                <h2 class="subheading">The INSERT INTO Statement</h2>
                <br />
                The &#39;INSERT 
                INTO&#39; statement helps you insert data into a table.<br /><br />

                <h2 class="subheading">SQL &#39;INSERT INTO&#39; Syntax</h2><br />
 
                        <div class="codehighlight">
                        INSERT INTO table <br />
                        (column-1, column-2, ... column-n) <br />
                        VALUES 
                        (value-1, value-2, ... value-n);
                        <br />
                        </div> 
                <br /> 
                <h2 class="subheading">The insert Statement Example</h2>
                The
                'Employees' tables contains the following columns and their respective data type as shown 
                below. 
                <br /><br />

                         <table border="0"><tr valign="bottom" ><td><h2 class="subheading">Table Name :</h2></td><td class="runtext14" >
                             Employees</td></tr></table>
                         </br> 
                
                           <table border="1" cellpadding="5" width="50%" style="border-color: #086D9C; border-collapse:collapse;">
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
                                    <td class="tablerows">smallint</td>
                                    <td class="tablerows">Allows Null</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">PhoneNo</td>
                                    <td class="tablerows">nvarchar(12)</td>
                                    <td class="tablerows">Allows Null</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">City</td>
                                    <td class="tablerows">nvarchar(50)</td>
                                    <td class="tablerows">Allows Null</td>
                                </tr>
                            </table>
                            </br>
                            The
                'Insert&nbsp; INTO' statement displays all the columns and data from the 
                'Employees' 
                table as shown 
                below.<br />
                            <div id="divCustTbl" runat="server" ></div>
                             
                       <br />
                    <div class="codehighlight">
                        INSERT INTO 
                        Employees<br />
                        (EmployeeID, EmployeeName, DateOfBirth, DesignationID, DeptID, PhoneNo, City)
                        <br />
                        VALUES
                      
                        (9, 'Anthony Frank', '1988-02-22', 2, 2, '323 243 49', 
                        'San Francisco'); </div> <br />            
                        
                        The above 
                &#39;INSERT INTO&quot; statement inserts a new record into the &#39;Employees&#39; 
                table. Here care must be taken to match the value entered in a 
                particular column to its datatype else the insert will fail. Also note that when 
                entering values for datatypes of char,varchar, nvarchar and date, enclose the 
                values within ' ' such as 'Anthony Frank'. values of datatype int, smallint goes 
                in as is without any quotes.<br /><br />
                    <div id="divCustAgainTBL" runat="server" ></div>
                <br />
                                     
    </div>  <!-- closing runtext15 -->

    <div class= "topic">
            <div class="Previous"><a class= "topic" href="SQLSelect.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLUpdate.aspx">Next Chapter » </a></div>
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