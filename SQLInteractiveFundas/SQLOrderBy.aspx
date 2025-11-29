<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLOrderBy.aspx.cs" Inherits="SQLInteractiveFundas_SQLOrderBy" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Order By Statement</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLOrderBy.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLOrderBy.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLOrderBy.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLANDOR.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLDataTypes.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Order By Clause</h2>

            <br />
            <div class="runtext15">
                It is assumed that you have gone through the previous tutorials and have a basic understanding of it.&nbsp; It is 
                also assumed that you have practised on the previous examples shown so that you have grasped the syntax notations  
                so that writing simple queries is possible by yourself.<br /><br />
               Here the 'ORDER 
                BY' 
                clause is executed on the 'Employees' table. <br /><br />              
        
                <h2 class="subheading">The ORDER BY clause</h2>
                <br />
                The &#39;ORDER 
                BY&quot; clause sorts the results either in ascending or descending order. By default it is ascending unless specified. 
                It is used in SELECT statements. You can use more than one column in the ORDER BY clause. 
                The only criteria is that whatever columns you are ordering by, it should be present in the list of columns that you are displaying.<br /><br />

               <h2 class="subheading">SQL ORDER BY clause in Select Statements. </h2> 

                <br />
 
                        <div class="codehighlight">
                        Select 
                            column_name1,column_name2,.... <br /> FROM  <br />table_name  <br />
                            where condition  <br />
                            Order By column_name3,column_name4....<br />
                        </div> 
                <br /> 
                                     
                <h2 class="subheading">The SELECT Statement Example with ORDER BY clause</h2>
                            <br />
                                 The Select statement on the  'Employees' table below displays all the employees. 
                            <br />
                            <br />
                             <div id="divSameEMPTbl" runat="server" ></div>
                            <br />
                                      
                The Select statement on the  'Employees' table below displays all the employees but it is arranged according to the employee names in ascending order 
                as shown 
                below.<br />
                           
                             
                       <br />
                    <div class="codehighlight">
                        Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City 
                        <br />
                        from  <br />Employees
                        <br />
                        ORDER BY EmployeeName</div> 
                <br />                
                    <div id="divSelectEMPTBL" runat="server" ></div>
                <br />                    
                     
                The Select statement on the  'Employees' table below displays all the employees but it is arranged according to the employee names in descending order 
                as shown below. To do this just add the word DESC to the end of the orderby column name.<br />
                           
                             
                       <br />
                    <div class="codehighlight">
                        Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City 
                        <br />
                        from Employees
                        <br />
                        ORDER BY EmployeeName desc</div> 
                <br />                
                    <div id="divSelectEMPTBLDESC" runat="server" ></div>
                <br />                       
                              
                <br />                   
        
                   
    </div>  <!-- closing runtext15 -->

    <div class= "topic">
            <div class="Previous"><a class= "topic" href="SQLANDOR.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLDataTypes.aspx">Next Chapter »</a></div>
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
