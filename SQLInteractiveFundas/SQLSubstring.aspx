<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLSubstring.aspx.cs" Inherits="SQLInteractiveFundas_SQLSubstring" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Substring Function </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLSubstring.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
		<!-- Ads -->
		<%
		    //Top Middle Row 3 AD's    
            Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		%>
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLSubstring.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLSubstring.aspx"));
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
            <h1 class="mainheading"> SQL <span class="style_h1"> - Substring Function </span></h1>

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLPatIndex.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLSQRTFunction.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Substring Function </h2>
            <br />

            <div class="runtext15">

                The Substring function returns a portion of the specified  string value based on starting position and number of characters to be returned.
                <br /><br />

                <h2 class="subheading">SQL Substring() SYNTAX</h2>
                <br />                        

                <div class="codehighlight">
                    Select Substring(String Value, Starting Position, Number of Characters) 
                    <br />
                </div>
                <br />
                          
                Note:The 'string value' can be a field name or expression that will be used as your input.The 'Starting position' indicates 
                from where the portion of string will be extracted from. The 'Number Of characters' is the number of characters that should be 
                extracted from the 'Starting Position'.
                <br /><br />
                        
                <h2 class="subheading">Substring Function Example </h2>
                <br /> 

                The <b>Employees</b> table has the following records:
                <br /><br />

                <!-- Products Table -->
                <div id="divEmpTbl" runat="server"></div>
                <br />

                To extract a portion of the employee names from the 'Employees' table, use the 'Substring' function 
                on the 'EmployeeName' column as shown below.
                <br /><br />
                        
                <div class="codehighlight">
                    "Select EmployeeID,EmployeeName, Substring(EmployeeName,3,4) as SubEmployeeName <br />from <br />Employees
                    <br />
                </div>
                <br />

                <div id="divSubTbl" runat="server"></div>
                <br />       

                Note: In the above example, the 'Substring' function takes all the values from the 'EmployeeName' column and then earmarks
                the 3rd character as the starting position. It next extracts four characters from that point including space and displays 
                this string in the 'SubEmployeeName' column.
                <br /><br />
                <br />

        </div>  <!-- closing runtext15 -->

        <div class="topic">
                <div class="Previous"><a class="topic" href="SQLPatIndex.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class="topic" href="SQLSQRTFunction.aspx">Next Chapter »</a></div>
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
