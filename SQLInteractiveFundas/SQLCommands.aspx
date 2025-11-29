<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLCommands.aspx.cs" Inherits="SQLInteractiveFundas_SQLCommands" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Distinct Statement in Interactive SQL</title>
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
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLCommands.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLCommands.aspx"));
            %>
		</div>

		<div id="main">			
            <h1 class="mainheading">Learn From <span class="style_h1"> - Interactive SQL</span></h1><br />
            <!-- Error message from other pages -->

            <br />
            <div class= "topic">
            <div class="Previous"><a class= "topic" href="#">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="#">Next Chapter » Update SQL</a></div>
            </div>

            <h2 class="subheading">SQL Tutorial - Database Commands</h2>

            <br />
            <div class="runtext15">
                 <h2 class="subheading"> Types of database commands</h2><br /><br />
               SQL commands are used to communicate with the database to perform 
                 a specific task be it to retrieve, insert, update or delete data etc. You also 
                 have commands to create tables, drop the tables, set permissions for users. 
                 Depending on their functionality, SQL commands are grouped into four major categories.<br /><br />
                 <h2 class="subheading"> DDL - Data Definition language</h2><br /><br />
                These commands are used to create and modify the database objects in the database.<br /><br />

                CREATE -    To create tables in the database<br />
                ALTER -     Alters the structure of the table in the database<br />
                DROP -      Deletes the table from the database<br />
                TRUNCATE -  Removes all records from a table<br />
                RENAME -    Renames a table<br />
        
                <br /><br />
                 <h2 class="subheading"> DML - Data Manipulation language</h2><br /><br />
                These commands are used to  statements are used for managing data in the database objects in the database.<br /><br />

                    SELECT - Retrieves data from a table in the database<br />
                    INSERT - Insert a new row of data into a table<br />
                    UPDATE - Updates an existing/set of data within a table<br />
                    DELETE - Deletes all or selected records from a table.<br />
                   
        
                <br /><br />
                <br />
                <h2 class="subheading"> DCL - Data Control language</h2><br /><br />
                These commands are used to create roles, permissions and access to database.<br /><br />

                    GRANT - Gives a user, access privilege to the database<br />
                    REVOKE - Withdraws access privileges given to a user.<br />
                   
        
                <br /><br />
                <br /> 
                 <h2 class="subheading"> TCL - Transaction Control language</h2><br /><br />
                These commands are used to  used to manage a set of transactions/changes occurring within a database.<br /><br />

                    COMMIT - Saves a set of changes done on the database. We can't Rollback after a Commit command.<br />
                    SAVEPOINT - Is a point in a transaction to which you can later roll back to in case the transaction doesnt complete.<br />
                    ROLLBACK - Restores the database to original  position since the last COMMIT transaction occurred. It undoes the changes made by any command but only before a commit is done<br />
                    
                   
        
                <br /><br />       
        
            <br />
            
        
           <h2 class="subheading">SQL Commands </h2>
                <br />
                

               
    </div>  <!-- closing runtext15 -->

    <div class= "topic">
    <div class="Previous"><a class= "topic" href="#">« Previous Chapter</a></div>
    <div class="movenext"><a class= "topic" href="SQLExampleUpdate.aspx">Next Chapter » Update SQL</a></div>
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