<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLLeftJoin.aspx.cs" Inherits="SQLInteractiveFundas_SQLLeftJoin" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Left Join Statement</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLLeftJoin.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLLeftJoin.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLLeftJoin.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLInnerJoin.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLRightJoin.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Left Join</h2>
            <br />
            <div class="runtext15">                 
                &#39;Left Join&#39; is a type of join that displays all the rows of the left table along with the matching data on the 
                right table.   <br /><br />
                 
                <h2 class="subheading">The Left Join</h2>
                <br />
                The &#39;Left Join &#39;is a type of outer join. It is also known as LEFT OUTER JOIN. This join retrieves all the records 
                from the left table and all the matching rows from the right table. It retrieves all the records from the left table even 
                when there are no matches in the right table. When a row in the left table has no matching rows in the right table, 
                the associated result set record will contains null values for all corresponding columns coming from the right table.<br /><br />

               <h2 class="subheading">SQL &#39;Left Join&#39; Syntax</h2> <br />              
              
               <div class="codehighlight">
                      Select tableA.column1,tableA.column-2,tableA.column-3,...tableA.column-n,tableB.column1, <br />
                      tableB.column2,.....tableB.columnn <br />
                      from table A  <br />
                      LEFT JOIN tableB on tableA.columnname= tableB.columnname
                        <br />
               </div> 
               <br />

                <h2 class="subheading">The Left Join Example</h2><br />

                Here let us assume that the 'Department' table is first table and placed on the left side.The
                'Department' table contains the following columns and their respective data as shown 
                below. <br /></br>

                <div class="codehighlight">
                    Select DeptID, DeptName  <br />from Employees
                </div> 
                <br />  
                            
                <div id="divDeptTbl" runat="server" ></div> <br />            
                            
                The Employees table now becomes the second table or goes on the right side. The
                'Employees' tables contains the following columns and their respective data as shown 
                below. <br /> <br /> 

                <div class="codehighlight">
                    Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City,Salary  <br />
                    from Department
                </div> <br />


                <div id="divEMPTbl" runat="server" ></div> <br />   
  
                <div class="codehighlight">
                    Select A.DeptID,A.DeptName, B.EmployeeID,B.EmployeeName,B.DateOfBirth, <br />
                    B.DesignationID,B.City,B.Salary  <br />
                    from Department A  <br />
                    Left Join  Employees B on A.DeptID=B.DeptID
                    <br />
                </div> 
                <br />                               

                <div id="divLeftTbl" runat="server" ></div> 
                <br />  
                        

                                Note: The Left Join occurs on the common column DeptID which is present in both the tables. Here each record 
                                in the first table is taken and checked against every record in the 'Employees' table to find a matching 
                                record. If so then it is selected and displayed else null values are returned for the said record. You will 
                                notice that department - Human Resources has no employees under it so the corresponding columns of the 
                                'Employees' table display null values.
                            <br /> <br /> 
                           <br />   
                            </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLInnerJoin.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLRightJoin.aspx">Next Chapter »</a></div>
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
