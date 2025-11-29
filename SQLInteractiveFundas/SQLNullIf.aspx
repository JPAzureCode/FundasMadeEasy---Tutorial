<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLNullIf.aspx.cs" Inherits="SQLInteractiveFundas_SQLNullIf" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL NullIf Function </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLNullIf.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLNullIf.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLNullIf.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLIsNull.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLCreateDB.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - NullIf Function</h2>

            <br />
            <div class="runtext15">

                NullIf function is a SQL Server function. It returns a null value when two expressions are equal. 
                <br /><br />      

                <h2 class="subheading">The NullIf Function </h2>
                <br />

                The &#39;NullIf&#39; function consists of two parameters. If the first parameter is equal to the second parameter's value then a null value
                is returned. If it is not equal, then the first expression's value is returned. 
                It acts in a manner that is opposite to that of the IsNull function.
                The expressions can be constants, column names, functions, subqueries or any combination of arithmetic, bitwise, and string operators.
                The most common use of NULLIF is to prevent runtime errors such as division by zero.
                <br /><br />

                <h2 class="subheading">NullIf  Syntax </h2> 
                <br />
 
                <div class="codehighlight">
                    NULLIF (expression1 , expression2)                      
                    <br />
                </div>                      
                <br /> 
                   
                <h2 class="subheading">NullIf example </h2>
                <br />

                <div class="codehighlight">
                      SELECT 70/ NULLIF(Col1 + Col2, 0) AS Value<br />                       
                </div>                    
                </br>

                In the above example, lets say we have an arithmetic function wherein we have a
                difference function in the denominator. The query below will fail if values being supplied to (Col1 + Col2) equal to 
                zero. So in this case the denominator's value will be changed to NULL if it was 0. This will change the result of the 
                entire calculation to NULL instead of causing a runtime error. Now if we use a Is Null function to enclose this whole function
                and use the second value of the IsNull function as  zero, we will get a zero value here.                             
                <br />
                <br /><br />
                               
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLIsNull.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLCreateDB.aspx">Next Chapter »</a></div>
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
