<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLRightJoin.aspx.cs" Inherits="SQLInteractiveFundas_SQLRightJoin" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Right Join Statement</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLRightJoin.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLRightJoin.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLRightJoin.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLLeftJoin.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLFullJoin.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Right Join</h2>
            <br />

            <div class="runtext15">                 
                &#39;Right Join&#39; is a type of join that displays all the rows from the right side table along with the matching data of 
                the left side table. <br /><br />

                <h2 class="subheading">The Right Join</h2><br />

                The &#39;Right Join &#39;is a type of outer join. It is also known as RIGHT OUTER JOIN. This join retrieves all the records 
                from the right table in conjunction with all the matching rows from the left table. Null values are returned for the left table 
                values where there are no matching records. <br /><br />

                <h2 class="subheading">SQL &#39;Right Join&#39; Syntax</h2>              
                <br />

                <div class="codehighlight">
                    Select tableA.column1,tableA.column-2,tableA.column-3,...tableA.column-n,tableB.column1, <br /> tableB.column2,.....tableB.columnn
                    <br /> from table A 
                    <br />RIGHT JOIN tableB on tableA.columnname= tableB.columnname
                    <br />
                </div> <br />

                <h2 class="subheading">The Right Join Example</h2><br />

                Here let us assume that the 'Employees' table is first table and placed on the left side.The
                'Employees' table contains the following columns and their respective data as shown 
                below. <br /></br>

                <div class="codehighlight">
                    Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City,Salary  <br /> from Employees
                </div> <br />  

                <div id="divEMPTbl" runat="server" ></div> <br />            

                The Department table now becomes the second table or goes on the right side. The
                'Department' tables contains the following columns and their respective data as shown 
                below. <br /> <br /> 

                <div class="codehighlight">
                Select DeptID, DeptName  <br />from Department
                </div> <br />

                <div id="divDeptTbl" runat="server" ></div>         
                <br />            
                    
                <div class="codehighlight">
                    Select A.EmployeeID,A.EmployeeName,A.DateOfBirth,A.DesignationID,A.City,<br />
                    A.Salary ,B.DeptID, B.DeptName  <br />
                    from Employees A  <br />
                    Right Join Department B on A.DeptID=B.DeptID
                    <br />
                </div> 
                           
                </br>
                <div id="divLeftTbl" runat="server" ></div> 
                <br />  
                    Note: The Right Join is the opposite of the Left Outer Join. Here all the records of the 'Department' table 
                    are taken and matching records from left table records. Since there are no columns matching in the left table 
                    for 'Human Resources', it returns NULL values in the left table.                            <br /> <br />  
                <br />   
            </div>  <!-- closing runtext15 -->

            <div class= "topic">
                    <div class="Previous"><a class= "topic" href="SQLLeftJoin.aspx">« Previous Chapter</a></div>
                    <div class="movenext"><a class= "topic" href="SQLFullJoin.aspx">Next Chapter »</a></div>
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
