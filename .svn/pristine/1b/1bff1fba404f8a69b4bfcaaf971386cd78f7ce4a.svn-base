<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLAlter.aspx.cs" Inherits="SQLInteractiveFundas_SQLAlter" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Alter Statement</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLAlter.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
		
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLAlter.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLAlter.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLDrop.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLConstraints.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - ALTER Statement</h2>

            <br />
            <div class="runtext15">
                The &#39;ALTER&#39; statement.&nbsp;is used to alter the structure of a table. It is a 'Data Definition Langauge' (DDL) command.<br />
                <br />
              
                <h2 class="subheading">The ALTER Statement</h2>
                <br />

                The &#39;ALTER&quot; statement modifies the structure of a table by adding/modifying/deleting column(s) to it. It can also 
                be used to add or drop a constraint on a table. Since it is DDL command, it is irrevocable. <br /><br />

                <h2 class="subheading">SQL ALTER Syntax and Example</h2> <br />

                <div class="codehighlight">
                    Alter table tablename add columnname datatype<br /><br />
                    Alter table Employees add JoinDate smalldatetime
                </div>
                <br />

                The above command adds a new column to an existing table<br /><br />

                <div class="codehighlight">
                    Alter table tablename drop column columnname <br /><br />
                    Alter table Employees drop column JoinDate 
                </div> 
                <br />

                The above command drops a column to an existing table<br /><br />

                <div class="codehighlight">
                    Alter table tablename Add constraint constraintname Primary key (columnname) <br /><br />
                    Alter table Designation Add constraint DesigPrimary Primary key (DesignationID)
                </div> 
                <br />

                The above command adds a primary key on a column in an existing table<br /><br />

                <div class="codehighlight">
                    Alter table tablename drop constraint constraintname<br /><br />
                    Alter table Designation drop constraint DesigPrimary
                </div>
                <br />

                The above command drops a constraint on an existing table<br /><br />

                <div class="codehighlight">
                    Alter table tablename Alter column columnname datatype <br /><br />
                    Alter table Employees Alter column PhoneNo int
                </div>
                <br />

                The above command changes the datatype of a column in an existing table<br /><br />
                <br />                            
                      
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLDrop.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLConstraints.aspx">Next Chapter »</a></div>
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

