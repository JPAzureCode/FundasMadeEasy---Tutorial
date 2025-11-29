<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLUnion.aspx.cs" Inherits="SQLInteractiveFundas_SQLUnion" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Union Statement </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLUnion.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLUnion.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLUnion.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLSelfJoin.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLTop.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Union</h2>

            <br />
            <div class="runtext15">
                 
                &#39;Union&#39; is an operator that combines the resultset of two or more select statements without displaying duplicate values. <br /><br />

                <h2 class="subheading">Union</h2>
                <br />

                The &#39;Union &#39;returns the resultset of two or more select statements from similar columns without repeating any value. 
                To use the Union operator, the columns returned must be present in all the tables it is being queried from and it must have the same name, datatype, same order. 
                Same order means that if the column 'City' is the second column in the first union statement, then it also must be the second column in the second 
                select statement too. The column lengths need not be of the same length. 
                To obtain even duplicate values you can replace UNION with a UNION ALL operator.<br /><br />

                <h2 class="subheading">SQL &#39;Union&#39; Syntax</h2> <br />
                 <div class="codehighlight">
                      Select column1,column-2,column-3,....column-n <br />from table A <br />
                      UNION<br />
                      Select column1,column-2,column-3,....column-n <br />from  tableB 
                      
                        <br />
                </div> 
                <br /> 

                <h2 class="subheading">SQL &#39;Union All&#39; Syntax</h2> <br />
                
                <div class="codehighlight">
                      Select column1,column-2,column-3,....column-n <br />from table A 
                     <br /> UNION ALL<br />
                      Select column1,column-2,column-3,....column-n <br />from  tableB 
                      
                        <br />
                </div> 
                <br /> 

                <h2 class="subheading">The Union Example</h2><br />

                The 'Employees' tables contains the following columns and their respective data as shown 
                below. <br />
                       
                </br>
                <div id="divEMPTbl" runat="server" ></div> <br /> 
                             
                <%--<br />
                <div class="codehighlight">
                   Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City,Salary <br />from Employees
                </div> 
                <br /><br />--%>                      
                
              
              The 'EmployeesCanada' table contains the following columns and their respective data as shown 
                above. <br />
                       
             </br>
             <div id="divCustTbl" runat="server" ></div> <br />  <br /> 
                             
                          
            <div class="codehighlight">
                SelectEmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City,Salary <br />
                from Employees <br /> 
                Union <br />
                Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City,Salary <br />
                from EmployeesCanada<br />
            </div> 
            <br />
                       
            </br>
            <div id="divUnionTbl" runat="server" ></div> <br />  <br /> 
                             

    </div>  <!-- closing runtext15 -->

    <div class= "topic">
            <div class="Previous"><a class= "topic" href="SQLSelfJoin.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLTop.aspx">Next Chapter »</a></div>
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