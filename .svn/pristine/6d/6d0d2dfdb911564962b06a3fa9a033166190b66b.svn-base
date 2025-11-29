<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLWildCard.aspx.cs" Inherits="SQLInteractiveFundas_SQLWildCard" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">


<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Wildcard </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLWildCard.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLWildCard.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLWildCard.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLLike.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLIn.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - WILDCARDS</h2>

            <br />
            <div class="runtext15">

                The &#39;WILDCARDS&#39; operator is used to get a set of matching or non matching records according to the condition given in a query. It is 
                used to&nbsp;retrieve a single/multiple record(s) from a table based on the condition you give. <br /><br />

                Here the 'WILDCARD' characters are executed on the 'Employees' table. 
                The wildcard character 'LIKE" has been explained previously so we will omit it out here.<br /><br />

              
        
                <h2 class="subheading">The _ character</h2>
                <br />

                The &#39;_&#39; character helps you retrieve data from a table following a specified pattern in a column that you specify in the WHERE clause. 
                It is a wild card character.It uses the _ sign to follow the pattern.<br /><br />
                
                <h2 class="subheading">SQL  Operator Syntax</h2> 
                

                <div id="divCommon" runat="server" ></div>
                <br />
 
                <div class="codehighlight">
                    Select column-3,column-1,column-2,... column-n<br /> 
                    from table <br />
                    where column3 like '-NNN%'<br />
                </div> 
                <br /> 

                <h2 class="subheading">The _ character Example</h2><br />

                The 'Employees' tables contains their respective data as shown 
                below. <br /></br>
                
                <div id="divEMPTbl" runat="server" ></div> <br />  <br />

                <%--
                The
                'Employees' tables contains their respective data as shown 
                above. <br />
                        <br />--%>

               <div class="codehighlight">
                   Select EmployeeID, EmployeeName, DateOfBirth, city, salary<br /> 
                   from Employees<br />
                   where EmployeeName like '__n%'
               </div>     
               <br />

                Note: There are 2 _ which makes it look like a single long one. So essentially I am looking for all employee names whose first 2 letters can be 
                anything, but the 3rd letter has to be 'n'. The '_' operator retrieves all the neccessary records from the 
                'Employees' table for employees whose names contain n in the 3rd character as shown below.<br /> <br /> 

                <div id="divLikeTBL" runat="server" ></div>
                <br />

                <h2 class="subheading">The RANGE character</h2>
                <br />

                The &#39;[&nbsp;]&#39; character helps you retrieve data from a range of values from a table following a specified pattern in a column that you specify 
                in the WHERE clause. It is a wild card character. It uses the [ ] sign to follow the pattern.<br /><br />

                <h2 class="subheading">SQL [ ] Operator Syntax</h2> 
                
                <div id="div1" runat="server" ></div>
                <br />
 
                <div class="codehighlight">
                Select column-3,column-1,column-2,... column-n <br />
                from table<br />
                where column3 like '[RANGE]'<br />
                </div> 
                <br /> 

                <h2 class="subheading">The [ ] character Example</h2>
                <br />

                <div class="codehighlight">
                    Select EmployeeID,EmployeeName,DateOfBirth,city, salary <br /> 
                    from Employees <br />
                    where EmployeeName  like '[a-r]%' 
                </div>       
                <br />
               
                <div id="divRangeTBL" runat="server" ></div> 
                <br /> 

                The '[ ]' operator retrieves all the neccessary records from the 'Employees' table for employees whose names start with 'A' upto 'R' as 
                shown above. Note that employee names starting with 'S' and 'T' present in the employees table are not 
                extracted as they fall beyond the range.
                <br /> 

                 <div id="div3" runat="server" ></div>
                <br /> 
        
                <h2 class="subheading">The RANGE EXCLUSION character</h2>
                <br />

                The &#39;[^&nbsp;]&#39; character helps you retrieve data from a range of values from a table NOT following a specified pattern 
                in a column that you specify in the WHERE clause. It is a wild card character.It uses the [^] sign to follow the pattern.<br /><br />

                <h2 class="subheading">SQL [^ ] Operator Syntax</h2>

                <div id="div2" runat="server" ></div>
                <br />
 
                <div class="codehighlight">
                    Select column-3,column-1,column-2,... column-n <br />
                    from table <br />
                    where column3 like '[^RANGE]'<br />
                </div> 
                <br /> 

                <h2 class="subheading">The [^ ] character Example</h2>
                <br />
                       
                <div class="codehighlight">
                        Select EmployeeID,EmployeeName,DateOfBirth,city, salary <br />
                        from Employees <br />
                        where EmployeeName  like '[^a-r]%' 
                </div>        
               <br />
               
                <div id="divNotRangeTBL" runat="server" ></div>
                <br />
                 
                The '[^ ]' operator retrieves all the neccessary records from the 'Employees' table for employees whose names&nbsp; do not start 
                with 'A' upto 'R' as shown above. Note that employee names starting with 'S' and 'T' present in the employees table are 
                now extracted as they fall within the range given.<br /> <br /> 

                <div id="div5" runat="server" ></div>
                <br />
                

               
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLLike.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLIn.aspx">Next Chapter »</a></div>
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
