<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLTutorialTemplate.aspx.cs" Inherits="SQLInteractiveFundas_SQLTutorialTemplate" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Insert Statement in Interactive SQL</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner(""));        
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
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLTutorialTemplate.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLTutorialTemplate.aspx"));
            %>
		</div>

		<div id="main">			
            <h1 class="mainheading">Learn From <span class="style_h1"> - Interactive SQL</span></h1><br />
            <!-- Error message from other pages -->

            <br />
            <div class="topic">
            <div class="Previous"><a class="topic" href="#">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="#">Next Chapter » Update SQL</a></div>
            </div>

            <h2 class="subheading">SQL Tutorial - Insert SQL Statement</h2>

            <br />
            <div class="runtext15">
                Shown below is some simple SQL, giving you the feel of Interactive SQL.<br />
                <br />
        
                The Page Loads with a New Employee Table, every time you visit.<br /><br />
                Here you can learn SQL DML Statements "Insert", "Update", "Select" and "Delete".</br>
                <br />

                Here all the SQL Statements are Executed on the same Employee Table.<br />
                You are expected to copy and paste the SQL Statements in the Text Area and execute.<br />
                The result you can see in the Grid Below.<br /><br />                

                You can write Your Own Insert SQL statements, for the Employee Table below and have a good learning experience.
        
                <%
                    Response.Write(objSQLFundasCommon.RegisterHTML());  
                %>
        
                <h2 class="subheading">The INSERT INTO Statement</h2>
                <br /><br />
                The INSERT INTO statement is used to insert a new row in a table. <br /><br />
                <b>SQL INSERT INTO Syntax</b> <br /><br />

                INSERT INTO statement in two ways. <br /><br />

                The first way doesn't specify the column names, only their values:<br /> <br />
                Note: Values of the columns need to be specified in the same order as in the Database Table.<br /><br />
 
                        <div class="codehighlight">
                        INSERT INTO table_name<br />
                        VALUES (value1, value2, value3,...)
                        <br />
                        </div> 
                <br /> 

                The second way specifies both the column names and the values to be inserted:<br /><br />
                Note: Here the columns of the Table can be specified in any order provided the values are in the same order.<br /><br />
                    <div class="codehighlight">
                INSERT INTO table_name (column1, column2, column3,...)<br />
                VALUES (value1, value2, value3,...)</div> <br /><br />
                
        
            <br />
            
        
           <h2 class="subheading">SQL INSERT INTO Example</h2>
                <br />
                

               
    </div>  <!-- closing runtext15 -->

    <div class="topic">
    <div class="Previous"><a class="topic" href="#">« Previous Chapter</a></div>
    <div class="movenext"><a class="topic" href="SQLExampleUpdate.aspx">Next Chapter » Update SQL</a></div>
    </div>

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