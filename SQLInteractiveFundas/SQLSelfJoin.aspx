<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLSelfJoin.aspx.cs" Inherits="SQLInteractiveFundas_SQLSelfJoin" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title>SQL Self Join Statement</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLSelfJoin.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLSelfJoin.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLSelfJoin.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLFullJoin.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLUnion.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Self Join</h2>
            <br />
            <div class="runtext15">
                            
                &#39;Self Join&#39; is a type of join that joins a table to itself. It is like having a table, a copy of that table and 
                joining the copy to the original table.<br /><br />
                 
                <h2 class="subheading">The Self Join</h2>
                <br />
                The &#39;Self Join &#39;is a type of inner join. Here you are joining a table to itself.  This type of join is normally used on a table
                that has a foreign key column and the primary key column in itself. So here the foreign key references its primary key. Since you are
                 joining a table to itself, it is identical to joining two tables as they both have the same name. To distinguish the columns from each table, 
                 aliases are used  for both tables.<br /><br />

               <h2 class="subheading">SQL &#39;Self Join&#39; Syntax</h2> <br />   
                          
               <div class="codehighlight">
                    SELECT a.column1, b.column1,a.column2, b.column2,... <br />    
                    FROM table1 a, table1 b <br />    
                    WHERE a.columnname = b.columnname  <br />                                                                    
               </div>  
               <br />

                <h2 class="subheading">The Self Join Example</h2><br />

                Let us take the 'EmployeeInfo' table as reference.This table contains the 'EmployeeName' as well as the 'ManagerID'
                as shown below.
                <br /><br/>

                <div class="codehighlight">
                    Select EmployeeID, EmployeeName,ManagerID,Designation  <br />
                    from EmployeeInfo
                </div> 
                <br /> 

                <div id="divEmpTbl" runat="server" ></div> <br />
                              
                Note: Here 'Georg Pipps' being the CEO , doesnt have a manager.   
                                   
                <br /><br />
                Now to display the employee name, along with his manager name instead of the 'ManagerID', the 'EmployeeInfo' table
                must be joined to itself and given an alias name. <br />
                <br />

                <div id="divLSelfTbl" runat="server" ></div> <br />  

                <div class="codehighlight">
                    SELECT a.EmployeeID, a.EmployeeName, b.ManagerID, <br />
                    b.EmployeeName AS "ManagerName",a.Designation <br /> 
                    FROM EmployeeInfo a, EmployeeInfo b <br /> 
                    WHERE a.ManagerID = b.EmployeeID<br />
                </div> 
                <br />

                 You can even use the below code to obtain the same results using an Inner Join. <br /> <br />

                <div class="codehighlight">
                    SELECT a.EmployeeID, a.EmployeeName, b.ManagerID, <br /> 
                     b.EmployeeName AS "ManagerName", a.Designation <br /> 
                    FROM EmployeeInfo a <br /> 
                    INNER JOIN  EmployeeInfo b on a.ManagerID= b.EmployeeID<br />
                </div> 
                <br />

            </div>  <!-- closing runtext15 -->

            <br />
        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLFullJoin.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLUnion.aspx">Next Chapter »</a></div>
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
