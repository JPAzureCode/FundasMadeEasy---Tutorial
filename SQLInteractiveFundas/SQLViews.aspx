<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLViews.aspx.cs" Inherits="SQLInteractiveFundas_SQLViews" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Views</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLViews.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLViews.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLViews.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLIdentity.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLDates.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Views</h2>
            <br />

            <div class="runtext15">
                The &#39;SQL VIEW &#39; is a database object. It provides derived data from one or more tables. It is normally stored as a 
                'Select' statement in the database.<br /><br />              
        
                <h2 class="subheading">The SQL VIEW</h2>
                <br />

                The &#39;SQL VIEW &quot; is an object that acts as a security mechanism in SQL Server. It is a virtual table based on a SQL query. A view does not contain
                data on its own. They provide security to the tables that lie underneath. A view provides a smokescreen by displaying data from one or more tables as if it is 
                coming from a single table. Each time the user queries the database for this view, it recreates the data from the tables by using the given SQL statement.
                <br /><br />

                <h2 class="subheading">Create View Syntax</h2> <br />
                 
                <div class="codehighlight">
                     Create VIEW viewname  <br />
                        as <br />
                        Select column1, column2, column3, column4 datatype, ....  columnn  <br />  
                        From<br />
                        tablename<br />
                        Where condition<br />
                </div> 
                <br />

                <h2 class="subheading">The SQL View Example</h2><br />
                You know the 'Employees' table as shown below<br /><br />

                <div id="divCommon" runat="server" ></div>
                <br />  

                <div class="codehighlight">
                        CREATE View view_Employees <br /> 
                   as  <br /> 
                   Select EmployeeID,EmployeeName,DateOfBirth,DesignationID, DeptID, PhoneNo, City <br />                        
                   From<br /> 
                   Employees<br /> 
                   Where DesignationID <> 1
                </div>
                <br />                                 
      
                <div id="divView" runat="server" ></div> <br />   

                In the above example, the 'view_Employees' view is created on the basis that the salary column is hidden and also the record that has DesignationID = 1.
                Now since the values are coming from the view 'view_Employees', it hides or encapsulates that the underlying table 'Employees'.<br />  <br /> 

                <h2 class="subheading">Updating a View Syntax</h2> 
                <br />
 
                <div class="codehighlight">
                     Create or replace VIEW viewname  <br />
                        as <br />
                        Select column1, column2, column3, column4 datatype, ....  columnn  <br />  
                        From<br />
                        tablename<br />
                        Where condition <br />
                </div> 
                <br />

                <h2 class="subheading">Dropping a View Syntax</h2> <br />
                <br />
 
                <div class="codehighlight">
                     Drop VIEW viewname  <br />                      
                </div> 
                <br /> <br />

            <div class= "topic">
                    <div class="Previous"><a class= "topic" href="SQLIdentity.aspx">« Previous Chapter</a></div>
                    <div class="movenext"><a class= "topic" href="SQLDates.aspx">Next Chapter »</a></div>
            </div>
            <br />
        </div>  <!-- closing runtext15 -->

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
