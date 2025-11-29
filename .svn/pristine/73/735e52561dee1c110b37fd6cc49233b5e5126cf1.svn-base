<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLBetween.aspx.cs" Inherits="SQLInteractiveFundas_SQLBetween" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Between Statement</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLBetween.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLBetween.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLBetween.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLIn.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLAlias.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Between operator</h2>

            <br />
            <div class="runtext15">
                The &#39;BETWEEN&#39; operator is used to test to see whether or not a column stated before the keyword BETWEEN contains a value 
                which is present  in "between" the two values stated in the condition inclusive of them.  <br />
                <br />

                <h2 class="subheading">The Between operator</h2>
                <br />

                The &#39;BETWEEN &#39; clause helps you to search for one or more records from a table based on a specified range 
                of values given in the condition.<br />
                <br />

                <h2 class="subheading">SQL &#39;BETWEEN&#39; operator Syntax</h2> 
                <br />
                
                <%--<div id="divCommon" runat="server" ></div>--%>
                
                <div class="codehighlight">
                    Select column-3,column-1,column-2,... column-n <br />
                    from table<br /> 
                    where column3 Between value1 and value2 
                    <br />
                </div> 
                <br /> 

                <h2 class="subheading">The Between operator Example</h2><br />

                The 'Employees' tables contains the following columns and their respective data type as shown below. <br />
                <br />
                            
                <div id="divEMPTbl" runat="server" ></div> 
                <br />

                <div class="codehighlight">
                    Select EmployeeID,EmployeeName,DateOfBirth,city, Salary<br /> 
                    from Employees <br />
                    where DateOfBirth between '01/01/1970' and '12/31/1980'
                </div> 
                <br /> 

                The 'BETWEEN' operator retrieves all the neccessary records from the 'Employees' table for employees 
                whose date of birth lie between '01/01/1970' and '12/31/1980' shown below.<br /> <br />
                 
                <div id="divBetweenTBL" runat="server" ></div>     
                <br />

                Note : You can also use NOT BETWEEN operator in the same manner to exclude the values between your range.
                <br />  <br /> 

                <h2 class="subheading">SQL &#39;Not BETWEEN&#39; operator Syntax</h2><br />

                <%--  <div id="div1" runat="server" ></div>--%>

                <div class="codehighlight">
                      Select column-3,column-1,column-2,... column-n <br />
                      from table <br />
                      where column3 NOT Between value1 and value2 <br />
                </div> 
                <br />         
                <br />
                
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLIn.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLAlias.aspx">Next Chapter »</a></div>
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