<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLWhere.aspx.cs" Inherits="SQLInteractiveFundas_SQLWhere" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Where Clause</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLWhere.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLWhere.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLWhere.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLDistinct.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLANDOR.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Where Clause</h2>

            <br />
            <div class="runtext15">
                It is assumed that you have gone through the previous tutorials and have a basic understanding of it.&nbsp; It is 
                also assumed that you have practised on the previous examples shown so that you have grasped the syntax notations  
                so that writing simple queries is possible by yourself.<br /><br />
               Here the 'WHERE' 
                clause is executed on the 'Employees' table. <br /><br />

              
        
                <h2 class="subheading">The WHERE clause</h2>
                <br />
                The &#39;WHERE&quot; clause acts as a filter to a query. It filters out certain records based on the criteria you supply and fetches records 
                if any, only if the given condition is satisfied. The 'WHERE' clause is used in 
                'SELECT', 'UPDATE' and 'DELETE' statements.<br /><br />
                <h2 class="subheading">SQL WHERE Syntax in Select, Update and Delete Statements</h2> 

                <br />
 
                        <div class="codehighlight">
                        Select 
                            column_name FROM table_name 
                            where condition<br />
                        </div> 
                <br /> 
                 
 
                        <div class="codehighlight">
                        Update  table_name set (column_name1 =value1,Column_name2=value2...)
                            where condition<br />
                        </div> 
                <br /> 
                 
 
                        <div class="codehighlight">
                        Delete FROM table_name 
                            where condition<br />
                        </div> 
                <br /> 

                <h2 class="subheading">The SELECT Statement Example with where clause</h2>
               
                            </br>
                            The
                &quot;Select statement on the  Employees&quot; table displays all the columns and data from the 
                'EMPLOYEES' 
                table as shown 
                below.<br />
                            <div id="divEMPTbl" runat="server" ></div>
                             
                       <br />
                    <div class="codehighlight">
                        Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,PhoneNo from 
                        Employees</div> 
                <br />
                               The 
                below 
                &#39;SELECT&quot; statement with the 'WHERE' clause brings out only the records that satisfy the given condition. Let's say we want only those employees who are from SAlt Lake city,we will pass this value in the 'WHERE' clause. 
                Note that since city is of datatype nvarchar we enclose the value in single 
                quotes. Also a where clause can be operated on one or more tables.<br /><br />
                 <div class="codehighlight">
                        Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,PhoneNo from 
                        Employees where City='Salt Lake City'</div> <br />  
                    <div id="divSelectEMPTBL" runat="server" ></div>
                <br />
                  <h2 class="subheading">The UPDATE Statement Example with where clause</h2>
               
                            </br>
                            The
                &quot;update statement on the  Employees&quot; table updates data in one or more columns based on the criteria 
                 as shown 
                below. It updates the EmployeeName and DateOfBirth columns where the EmployeeID=4<br />
                            <div id="div1" runat="server" ></div>
                             
                       <br />
                 <div class="codehighlight">
                        Update Employees  set EmployeeName ='Jon Lord',DateOfBirth ='09-16-1982' where EmployeeID=4</div> 
                    <div id="div2" runat="server" ></div>
                <br />
                    <h2 class="subheading">The DELETE Statement Example with where clause</h2>
                    </br>
               The
                &quot;Delete statement on the  Employees&quot; table updates the table based on the criteria 
                 as shown. It will delete the record where the EmployeeID=2 
                below.<br />
                            <div id="div3" runat="server" ></div>
                             
                       <br />
                 <div class="codehighlight">
                        Delete from  Employees where EmployeeID=2</div> <br />  
                    <div id="div4" runat="server" ></div>
        
            <br />
                   
    </div>  <!-- closing runtext15 -->

    <div class= "topic">
            <div class="Previous"><a class= "topic" href="SQLDistinct.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLANDOR.aspx">Next Chapter »</a></div>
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
