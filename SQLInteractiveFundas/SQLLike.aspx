<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLLike.aspx.cs" Inherits="SQLInteractiveFundas_SQLLike" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Like Statement </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLLike.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLLike.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLLike.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLTop.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLWildCard.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - LIKE OPERATOR</h2>

            <br />
            <div class="runtext15">

                The &#39;LIKE&#39; operator is used to get a set of records similar to the condition given in a query. It is 
                used to&nbsp;retrieve a single/multiple record(s) from a table based on the condition you give. <br /><br />

                Here the 'LIKE' operator is executed on the 'Employees' table. <br /><br />              
        
                <h2 class="subheading">The LIKE OPERATOR</h2><br />

                The &#39;LIKE&#39; operator helps you retrieve data from a table following a specified pattern in a column that you specify in the WHERE clause. 
                It is a wild card character.It uses the % sign to follow the pattern.<br /><br />

                <h2 class="subheading">SQL LIKE Operator Syntax</h2> 

                <div id="divCommon" runat="server" ></div>
                <br />
 
                <div class="codehighlight">
                    Select column-3,column-1,column-2,... column-n <br />
                    from table <br />
                    where column-3 like 's%'
                    <br />
                </div> 
                <br /> 

                <h2 class="subheading">The LIKE Operator Example</h2><br />
                
                The 'Employees' tables contains their respective data as shown 
                below. <br /></br>

                <div id="divEMPTbl" runat="server" ></div> <br />  

                <div class="codehighlight">
                    Select EmployeeID, EmployeeName, DateOfBirth, city, salary <br /> 
                    from Employees<br /> 
                    where city like 's%'
                </div> 
                <br />  
                 
                The 'LIKE' operator retrieves all the neccessary records from the 
                'Employees' table for cities beginning with the letter 's' as shown below.<br /> <br /> 

                <div id="divLikeTBL" runat="server" ></div>
                <br /> <br />
               
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLTop.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLWildCard.aspx">Next Chapter »</a></div>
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
