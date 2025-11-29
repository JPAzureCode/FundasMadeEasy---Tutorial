<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLSelectInto.aspx.cs" Inherits="SQLInteractiveFundas_SQLSelectInto" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Select Into Statement </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLSelectInto.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLSelectInto.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLSelectInto.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLAlias.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLCreateTable.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Select Into</h2>

            <br />
            <div class="runtext15">
                 
                &#39;Select Into&#39; command creates a copy of a table from where it is copying along with the values from the original table. <br /><br />

                <h2 class="subheading">Select Into</h2>
                <br />

                The &#39;Select Into &#39;can also be used to copy  either only certain columns or all columns from the original table. 
                It can be used to combine data from several tables or views into one table. The structure of the new table is defined by 
                the properties of the columns of the original tables along with their constraints.<br /><br />

                <h2 class="subheading">SQL &#39;Select Into&#39; Syntax</h2> <br />

                <div class="codehighlight">
                      Select column1,column-2,column-3,....column-n <br />
                      into  <br />
                      new_tableA <br />
                      from  <br />
                      tableB 
                        <br />
                </div> 
                <br /> 
              
                <h2 class="subheading">The Select Into Example</h2><br />

                The 'Employees' tables contains the following columns and their respective data as shown 
                below. <br />
                <br />
                
                <div id="divEMPTbl" runat="server" ></div>
                <br />

                The 'EmployeesEngland' table can be created as shown below. <br />
                <br />
                          
                <div class="codehighlight">
                      Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City,Salary<br /> 
                      into <br /> 
                      EmployeesEngland <br />
                      from <br />
                      Employees                       
                        <br />
                </div>                    
                             
                <br />

                Note: This command will throw an error if the table already exists as it creates. So in that case, use an insert statement instead of a select command.
                <br />
                <br />                
                <br />  

        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLAlias.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLCreateTable.aspx">Next Chapter »</a></div>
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