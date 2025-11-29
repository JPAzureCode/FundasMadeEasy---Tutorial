<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLFullJoin.aspx.cs" Inherits="SQLInteractiveFundas_SQLFullJoin" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Full Join Statement </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLFullJoin.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLFullJoin.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLFullJoin.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLRightJoin.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLSelfJoin.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Full Join</h2>

            <br />
            <div class="runtext15">
                 
                &#39;Full Join&#39; is a type of join that displays all the records of the tables that are joined regardless of the matching data. <br /><br />              
        
                <h2 class="subheading">The Full Join</h2>
                <br />
                                The &#39;Full Join &#39;is a type of outer join. It is a combination of the Right Outer Join and the Left Outer Join.It 
                returns records where conditions are met and null values where there are no matching data.<br /><br />

                <h2 class="subheading">SQL &#39;Full Outer Join&#39; Syntax</h2> <br />

                <div class="codehighlight">
                      Select tableA.column1,tableA.column-2,tableA.column-3,...tableA.column-n,tableB.column1,<br />
                      tableB.column2,.....tableB.columnn<br />
                      from table A  <br />
                      FULL JOIN tableB on tableA.columnname= tableB.columnname
                      <br />
                </div> 
                <br /> 

                <h2 class="subheading">The Full Join Example</h2><br />

                The 'Employees' tables contains the following columns and their respective data as shown 
                below. <br />
                       
                </br>
                <div id="divEMPTbl" runat="server" ></div> <br />

                <%--<div class="codehighlight">
                   Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City,Salary <br /> 
                   from Employees
                </div> 
                <br />--%>              
              
                The
                'Department' table contains the following columns and their respective data as shown 
                below. <br />
                       
                </br>
                <div id="divDeptTbl" runat="server" ></div> <br /> 
                          
                <div class="codehighlight">
                    Select A.EmployeeID, A.EmployeeName, A.DateOfBirth, A.DesignationID, A.City, A.Salary ,<br />
                    B.DeptID, B.DeptName  <br />
                    from Employees A  <br />
                    Full Join Department B on A.DeptID=B.DeptID
                    <br />
                </div> 
                <br />
                       

                <div id="divFullTbl" runat="server" ></div> 
                <br />

                       Note: The Full Join occurs on the common column 
                DeptID which is present in both the tables. The unmatched records in both the tables are displayed in conjunction with their null values.
                <br /> 
                <br />
                

               
        </div>  <!-- closing runtext15 -->

        <br />
        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLRightJoin.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLSelfJoin.aspx">Next Chapter »</a></div>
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
