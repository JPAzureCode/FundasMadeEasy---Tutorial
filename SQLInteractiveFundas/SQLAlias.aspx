<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLAlias.aspx.cs" Inherits="SQLInteractiveFundas_SQLAlias" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Alias Statement</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLAlias.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLAlias.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLAlias.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLBetween.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLSelectInto.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Alias</h2>

            <br />
            <div class="runtext15">
                 
                &#39;Alias&#39;  is used rename a column making it more readable or shortened as per the requirements. The alias name is
                displayed in the column header instead of the original name. 
                <br /><br />              
        
                <h2 class="subheading">The Alias Name</h2>
                <br />

                The &#39;ALIAS &#39; name helps you to rename a column from its original name temporarily ie. only the display header of that column's name is 
                changed temporarily to the given alias name.<br /><br />

                <h2 class="subheading">SQL Alias name Syntax</h2> 
                <br />

                <%--<div id="divCommon" runat="server" ></div>--%>
                
                <div class="codehighlight">
                    Select column-3 as Col3 ,column-1 as Col1,column-2 as Col2,... column-n  <br />
                    from table
                    <br />
                </div> 
                <br /> 

                <h2 class="subheading">The Alias name Example</h2><br />

                The 'Employees' tables contains their respective data as shown 
                below. <br />
                       
                <br />
                <div id="divEMPTbl" runat="server" ></div> <br /> 

                <div class="codehighlight">
                    Select EmployeeID,EmployeeName,DateOfBirth as DOB,DesignationID,DeptID,City,Salary  <br />
                    from Employees
                </div> 
                <br /> 

                Note : You can also use the ALIAS name for a table in the same manner to rename it temporarily.
                <br />  <br /> 

                <h2 class="subheading">SQL &#39;ALIAS&#39; table name Syntax</h2> <br />
                              
                <div class="codehighlight">
                      Select column-3,column-1,column-2,... column-n  <br />
                      from table2 as Alias_Name  <br />
                      where condition <br />
                </div> 
                <br />           
                <br />
             
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLBetween.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLSelectInto.aspx">Next Chapter »</a></div>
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
