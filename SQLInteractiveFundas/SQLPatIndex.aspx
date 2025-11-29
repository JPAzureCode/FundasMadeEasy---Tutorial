<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLPatIndex.aspx.cs" Inherits="SQLInteractiveFundas_SQLPatIndex" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL PatIndex Function </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLPatIndex.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
		
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLPatIndex.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLPatIndex.aspx"));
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

            <h1 class="mainheading"> SQL <span class="style_h1"> - PatIndex Function </span></h1>
            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLHAVINGClause.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLSubstring.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - PatIndex Function </h2>
            <br />

            <div class="runtext15">
                
                The PatIndex function is used to search through a specified expression for a particular pattern and returns to the starting position 
                of the first occurence of that pattern in the expression.
                <br /><br />

                <h2 class="subheading">SQL PatIndex() SYNTAX</h2>
                <br />
                                        
                <div class="codehighlight">
                    Select PATINDEX ( '%pattern%' , expression )
                    <br />
                </div>
                <br />
                          
                Note: Here 'pattern' is the character string you are searching for and 'expression' is the string in which you are 
                searching. Normally the expression is a column in a table. The "%" sign is needed on the front and back of the pattern, 
                unless you are searching for the pattern at the beginning and/or ending of the expression.
                <br /><br />

                h2 class="subheading">PatIndex Function Example </h2>
                <br /> 

                The <b>Employees</b> table has the following records:
                <br /><br />

                <!-- Products Table -->
                <div id="divEmpTbl" runat="server"></div>
                <br />

                To find the occurence of the employee's name 'Douglas' from the 'Employees' table, use the 'PatIndex' function on the 'EmployeeName' column 
                as shown below.
                <br /><br />
                        
                <div class="codehighlight">
                    "Select EmployeeID,employeename, PATINDEX ( '%Douglas%' , EmployeeName ) as MatchingName <br />from <br />Employees
                    <br />
                </div>
                <br />

                <div id="divSubTbl" runat="server"></div>
                <br />             

                Note: In the above example, the 'PatIndex' function searches through every value in the 'EmployeeName' column for the matching pattern. If not found,
                It returns a value of zero. However when it does find a match, it return the position of the first occurence of the matching pattern. 
                Hence in the fourth record, it find the matching pattern at the 10th position which it returns.
                <br /><br /><br />

        </div>  <!-- closing runtext15 -->

        <div class="topic">
                <div class="Previous"><a class="topic" href="SQLHAVINGClause.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class="topic" href="SQLSubstring.aspx">Next Chapter »</a></div>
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

