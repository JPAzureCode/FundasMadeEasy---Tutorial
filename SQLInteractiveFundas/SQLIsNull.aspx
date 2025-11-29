<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLIsNull.aspx.cs" Inherits="SQLInteractiveFundas_SQLIsNull" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL IsNull Function </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLIsNull.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLIsNull.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLIsNull.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLNulls.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLNullIf.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - IsNull Function</h2>

            <br />
            <div class="runtext15">

                IsNull function is a SQL Server function. It replaces a null value with a predefined value found inside the function. 
                <br /><br />      

                <h2 class="subheading">The Null Value </h2>
                <br />

                The &#39;IsNull&quot; function consists of two parameters. If the first parameter evaluates to a NULL value then the second parameter's value 
                defined in the function is returned else first parameter's value is returned. 
                <br /><br />

                <h2 class="subheading">IsNull Syntax </h2> 
                <br /> 

                <div class="codehighlight">
                    ISNULL (check_expression ,replacement_value)                      
                    <br />
                </div>
                <br />

                As seen above if the check_expression returns a null value, then the null value will be replaced by the replacement value.
                <br /><br /> 

                <h2 class="subheading">IsNull example </h2>
                <br />

                <div class="codehighlight">
                    Select StudentID,StudentName, ISNULL(Height,165) As StudentHeight from Students
                </div>                    
                <br />

                In the above example, we have a 'Students' table  which takes in the 'Height' details of each student. Since it is an optional column ie. while
                entering a students record, this column can be omitted. So while taking the list height of all the students details, we are assumming that all null
                values of height be replaced by 165. 
                <br />
                <br /><br />                

               
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLNulls.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLNullIf.aspx">Next Chapter »</a></div>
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
