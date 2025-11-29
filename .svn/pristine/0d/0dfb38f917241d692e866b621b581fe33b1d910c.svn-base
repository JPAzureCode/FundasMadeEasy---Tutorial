<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLDelete.aspx.cs" Inherits="SQLInteractiveFundas_SQLDelete" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Delete Statement </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLDelete.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLDelete.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLDelete.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLUpdate.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLDistinct.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - DELETE STATEMENT</h2>

            <br />
            <div class="runtext15">
                The 
                &#39;DELETE&#39; statement is used to delete a single/multiple  records according to the where condition given in a query. It is 
               a DML statement. <br /><br />
              
                <h2 class="subheading">The DELETE statement</h2>
                <br />
                The &#39;DELETE &#39; statement helps you delete one or more records from a table based on the where condition.<br /><br />

                 <h2 class="subheading">SQL DELETE Syntax</h2> <br />
                        <div class="codehighlight">
                        Delete from tablename where condition
                        <br />
                        </div> 
                        <br />

                
                <h2 class="subheading">The DELETE statement Example</h2>
                <br />

                The
                'Employees' tables contains the following columns and their respective data type as shown 
                below. <br /><br />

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
                'Employees' tables contains the respective data as shown 
                below. <br />
                       
                       <br />
                 <div id="divCommon" runat="server" ></div>
                <br />


                    <div class="codehighlight">
                       Delete from Employees where EmployeeName ='Anthony Frank' </div> <br /> 
               Also note that when 
                entering values for datatypes of char,varchar, nvarchar and date, enclose the 
                values within ' ' such as 'Anthony Frank'. values of datatype int, smallint goes 
                in as is without any quotes.
            <br /> 
        
                <br /><br />
                

               
    </div>  <!-- closing runtext15 -->

    <div class= "topic">
            <div class="Previous"><a class= "topic" href="SQLUpdate.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLDistinct.aspx">Next Chapter »</a></div>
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

