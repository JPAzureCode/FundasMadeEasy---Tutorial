<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLANDOR.aspx.cs" Inherits="SQLInteractiveFundas_SQLANDOR" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL And, SQL OR </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLANDOR.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLANDOR.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLANDOR.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLWhere.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLOrderBy.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - AND Operator</h2>

            <br />
            <div class="runtext15">
                It is assumed that you have gone through the previous tutorials and have a basic understanding of it.&nbsp; It is 
                also assumed that you have practised on the previous examples shown so that you have grasped the syntax notations  
                so that writing simple queries is possible by yourself.<br /><br />
               Here the 'AND' 
                operator is executed on the 'Employees', 'Department' and 'Designation' tables. <br /><br />

              
        
                <h2 class="subheading">The AND operator</h2>
                <br />
                The &#39;AND&quot; operator acts as a conjunction to a multiple set of conditions. It displays a resultset only if all the conditions are 
                true. The AND operator can be used n number of times. It is used in the WHERE 
                clause.<br /><br />
               <h2 class="subheading">SQL WHERE Syntax in Select, Update and Delete Statements</h2> <br />
               
 
                        <div class="codehighlight">
                        Select 
                            column_name FROM table_name 
                            where condition1 AND condition2 AND condition3....<br />
                        </div> 
                
                 <br />
 
                        <div class="codehighlight">
                        Update  table_name set (column_name1 =value1,Column_name2=value2,Column_name3=value3)
                            where condition1 AND Condition2 AND condition3....<br />
                        </div> 
                <br /> 
                
 
                        <div class="codehighlight">
                        Delete FROM table_name 
                            where condition1 AND condition2 And Condition3....<br />
                        </div> 
                <br />                
                           
                           
                <h2 class="subheading">The SELECT Statement Example with AND operator</h2>
               
                            </br>
                            <div id="divDesignation" runat="server" ></div>
                            </br>
                            The above table displays all the records present in the 'Designation' table.
                            <br /><br />

                            The below table displays all the details of the employees present in the 'EMPLOYEES' table.
                            <br /><br />
                
                            <div id="divSameEMPTbl" runat="server" ></div>
                             
                       <br />
                       The Select statement on the  'Employees' table below displays all the employees who are in 'Development' department and is 'CTO' 
                as shown 
                below. Since there is only one record that satisfies all the given conditions, 
                it pulls only that up.<br /><br />

                    <div class="codehighlight">
                        Select a.EmployeeName,b.Designation ,a.City 
                        <br />
                        from Employees a, Designation b
                        <br />
                        where a.DesignationID=b.DesignationId
                        <br />
                        AND b.Designation='CTO'
                        <br />
                        AND a.City='San Francisco'</div> 
                <br />                
                    <div id="divSelectEMPTBL" runat="server" ></div>
                <br />
                     <h2 class="subheading">The SELECT statement example with OR operator</h2>
                <br />       
                          
                        The &#39;OR&quot; operator acts as a conjunction to a multiple set of conditions. It displays a resultset 
                when any of the conditions are satisfied. The OR operator can be used n number of times. It is used in the WHERE 
                clause.<br />
                            <br />
                 <div class="codehighlight">
                        Select EmployeeName,City 
                        <br />
                        from Employees 
                        <br />
                        where city='New Orleans'
                        <br />
                        OR City='New York'
                        <br /></div> 
                       
                <br />                
                    <div id="divORCityTBL" runat="server" ></div>                    
                <br />                   
        
                         <br />
                

               
    </div>  <!-- closing runtext15 -->

    <div class= "topic">
            <div class="Previous"><a class= "topic" href="SQLWhere.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLOrderBy.aspx">Next Chapter »</a></div>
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
