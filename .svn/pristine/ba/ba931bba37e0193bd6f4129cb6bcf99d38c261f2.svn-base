<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLInnerJoin.aspx.cs" Inherits="SQLInteractiveFundas_SQLInnerJoin" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Inner Join Statement</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLInnerJoin.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLInnerJoin.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLInnerJoin.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLJoins.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLLeftJoin.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Inner Join</h2>

            <br />
            <div class="runtext15">
                 
                &#39;Inner Join&#39; is a type of join that displays only the rows that have a match in both the joined tables. 
                That means that for every record returned in table A, there has to be a matching record in table B.  <br /><br />

               <h2 class="subheading">The Inner Join</h2><br />

                The &#39;Inner Join &#39;is one of the most frequently used type of join. It is also known as EQUI JOIN. 
                The Where clause contains an '=' sign that acts as a comparison operator. You can even substitute the '=' sign with the keyword JOIN 
                instead to denote it as an Inner Join.<br /><br />

               <h2 class="subheading">SQL &#39;Inner Join&#39; Syntax</h2><br />

                 <div class="codehighlight">
                      Select tableA.column1,tableA.column-2,tableA.column-3,...tableA.column-n,tableB.column1, <br />
                      tableB.column2, .....tableB.columnn
                       <br />from tableA, tableB 
                       <br />where tableA.columnname= tableB.columnname
                        <br />
                </div> 
                <br /> 

                 <div class="codehighlight">
                      Select tableA.column1,tableA.column-2,tableA.column-3,...tableA.column-n,tableB.column1, <br />
                      tableB.column2,.....tableB.columnn
                      <br /> from table A <br /> INNER JOIN tableB on tableA.columnname= tableB.columnname
                        <br />
                </div> 
                <br />

                <h2 class="subheading">The Inner Join Example</h2><br />
                The
                'Employees' tables contains the following columns and their respective data type as shown 
                below. <br />
                       
                            </br>
                            <div id="divEMPTbl" runat="server" ></div> <br />                              
                       <br />
             
              The
                'Department' table contains their respective data type as shown 
                below. <br />
                       
                </br>
                <div id="divDeptTbl" runat="server" ></div>                       
                       
               <br /> 
                          
               <div class="codehighlight">
                      Select A.EmployeeID,A.EmployeeName,A.DateOfBirth,A.DesignationID,A.City,<br />
                      A.Salary,B.DeptID, B.DeptName <br />
                      from Employees A <br />
                      Inner Join Department B on A.DeptID=B.DeptID
                        <br />
               </div> 
               <br />
                       
                
                <div id="divInnerTbl" runat="server" ></div> <br /> 
                             
                <br />
                Note: The Inner Join occurs on the common column DeptID which is present in both the tables. Here each record in the first table 
                is taken and checked against every record in the Department table to find a matching record. If so then only it is 
                selected and displayed.
                <br /> 
           <br />
           <br />
                

               
    </div>  <!-- closing runtext15 -->

    <div class= "topic">
            <div class="Previous"><a class= "topic" href="SQLJoins.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLLeftJoin.aspx">Next Chapter »</a></div>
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

