<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLSelect.aspx.cs" Inherits="SQLInteractiveFundas_SQLSelect" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags()); 
    %>

    <title> SQL Select Statement </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLSelect.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLSelect.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLSelect.aspx"));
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
            <div class="Previous"><a class= "topic" href="http://www.fundasmadeeasy.com/Default.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLInsert.aspx">Next Chapter » </a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - SELECT SQL Statement</h2>

            <br />
            <div class="runtext15">
                The basic or the first statement in T-SQL is the &#39;SELECT&#39; statement.&nbsp; It is 
                used to&nbsp;retrieve records from the database. It consists of 2 parts, the 
                columns that you are selecting as well as from which table(s).<br /><br />
               <%--Here the 'SELECT' statement is executed on the 'Employees' table. <br />--%>
                      
                <h2 class="subheading">The SELECT Statement</h2>
                <br />
                The &#39;SELECT&quot; statement helps you select data from one or more tables. When you 
                want to retrieve all the columns of a table, you can use the &#39;*&#39; clause in your 
                &#39;SELECT&#39; statement.<br /><br />

               <h2 class="subheading">SQL SELECT Syntax</h2> <br />

 
                <div class="codehighlight">
                Select *  <br />FROM table_name 
                <br />
                </div> 
                <br />
                 
                <h2 class="subheading">The SELECT Statement Example</h2><br />

                The
                'Employees' tables contains the following columns and their respective data type as shown 
                below. <br /><br />

                         <table border="0"><tr valign="bottom" ><td><h2 class="subheading">Table Name :</h2></td><td class="runtext14" >
                             Employees</td></tr></table>
                         </br> 
                
                           <table border="1" cellpadding="5" width="50%" style="border-color: #086D9C; border-collapse:collapse;" >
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
                                <%--<tr>
                                    <td class="tablerows">DesignationID</td>
                                    <td class="tablerows">smallint</td>
                                    <td class="tablerows">Allows Null</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">DeptID</td>
                                    <td class="tablerows">smallint(50)</td>
                                    <td class="tablerows">Allows Null</td>
                                </tr>--%>
                                <tr>
                                    <td class="tablerows">PhoneNo</td>
                                    <td class="tablerows">nchar(10)</td>
                                    <td class="tablerows">Allows Null</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">City</td>
                                    <td class="tablerows">varchar(50)</td>
                                    <td class="tablerows">Allows Null</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">Salary</td>
                                    <td class="tablerows">decimal(5, 2)</td>
                                    <td class="tablerows">Allows Null</td>
                                </tr>

                            </table>
                            </br>
                             <div class="codehighlight">
                        Select * from <br /> 
                        Employees</div> <br />
                            The
                &quot;Select * from Employees&quot; statement displays all the columns and data from the 
                'EMPLOYEES' 
                table as shown 
                below.<br /><br />

                            <div id="divCustTbl" runat="server" ></div>
                             
                       <br />
                    <div class="codehighlight">
                        Select EmployeeID, EmployeeName, DateOfBirth, PhoneNo, City, Salary  <br />from 
                        Employees</div> <br />           
                        
                        The above 
                &#39;SELECT&quot; statement also brings out all the columns and data from the &#39;EMPLOYEES&#39; 
                table as you have explicitly called every column. This type of explicit calling 
                is preferred to use of &#39;*&#39; in &#39;SELECT&#39; statements, the reason we shall see later 
                on as we progress.<br /><br />
                    <div id="divCustAgainTBL" runat="server" ></div>
                <br />
                SQL is NOT case sensitive.You can write it as 'SELECT' or 'select'. It operates in the same manner.
                
        
            <br />
               
    </div>  <!-- closing runtext15 -->
          
    <br /><br />
    <div class= "topic">
    <div class="Previous"><a class= "topic" href="ADSQL_SUBQUERYUsage.aspx">« Previous Chapter</a></div>
    <div class="movenext"><a class= "topic" href="SQLInsert.aspx">Next Chapter » </a></div>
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
