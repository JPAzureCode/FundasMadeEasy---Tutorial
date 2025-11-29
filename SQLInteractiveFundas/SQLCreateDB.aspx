<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLCreateDB.aspx.cs" Inherits="SQLInteractiveFundas_SQLCreateDB" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Create Database</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLCreateDB.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
		<!-- Ads -->
		<%
		    //Top Middle Row 3 AD's    
            //Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		%>
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLCreateDB.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLCreateDB.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLNullIf.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLFunction.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Create Database</h2>

            <br />
            <div class="runtext15">
                 
                &#39;Create DB&#39; command creates a new database in your SQL server. 
                <br /><br />

                <h2 class="subheading">Create Database</h2>
                <br />

                The &#39;Create Database&#39; command creates the database, data files and transaction logs automatically in the default location unless specified. 
                <%--However to create a new database you must be in the master database.--%> You can use the 
                new query window of the SQL Managament studio to do this.
                <br /><br />

                 <h2 class="subheading">SQL &#39;Create DB&#39; Syntax</h2> 
                 <br />

                 <div class="codehighlight">
                     CREATE DATABASE database_name                       
                    <br />
                </div> 
                <br /> 
              
                <h2 class="subheading">The Create Database Example</h2>              
                <br /> 
                          
                <div class="codehighlight">
                    USE master<br />
                    GO<br />
                    CREATE DATABASE CompanyPayroll<br />
                    ON<br />
                    ( NAME = CompanyPayroll_dat,<br />
                       FILENAME = 'd:microsoft sql server\mssql\data\CompanyPayroll.mdf',<br />                       
                    LOG ON<br />
                    ( NAME = 'CompanyPayroll_log',<br />
                       FILENAME = 'd:microsoft sql server\mssql\data\CompanyPayroll.ldf',<br />                       
                    GO
                      
                        <br />
                </div>                                                 
                <br />
                <br />                

               
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLNullIf.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLFunction.aspx">Next Chapter »</a></div>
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