<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLConstraints.aspx.cs" Inherits="SQLInteractiveFundas_SQLConstraints" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Contstraints</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLConstraints.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLConstraints.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLConstraints.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLAlter.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLNotNullConstraint.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Constraints</h2>

            <br />
            <div class="runtext15">
                 
                &#39;Constraints&#39; are used to set integrity rules to tables and columns. <br /><br />

                <h2 class="subheading">Create Table</h2>
                <br />

                The &#39;Constraints&#39; are used to check the type of data that goes into a column. This maintains the integrity of 
                the table. Constraints can be defined in two ways:<br />

                <ul>
                    <li>Column Level Constraints - created along with the creation of the column as part of the column creation and
                     applies only to that column</li> 
                     <li>Table Level Constraints - created along with the creation of the table and declared independantly of that of 
                     the column. This type of creation is normally done when you create a constraint as a combination of two or more 
                     columns in a table. </li>
                </ul>
                <br />

                <h2 class="subheading">SQL &#39;Constraints&#39; Syntax</h2> <br />

                <div class="codehighlight">
                     CREATE Table tablename<br />
                     (<br />
                        column1 datatype   PRIMARY KEY,<br />
                        column2 datatype,<br />
                        column3 datatype,<br />
                        column4 datatype,<br />
                        .<br />
                        .<br />
                        .<br />
                        columnn datatype    <br />                     
                     ) 
                      
                        <br />
                 </div> 
                 <br />

                The above method of creating a table creates a 'Primary Key' constraint on column1 at the column level as it is 
                defined as part of a column definition.
                <br /><br /> 

                <div class="codehighlight">
                     CREATE Table tablename<br />
                     (<br />
                        column1 datatype,<br />
                        column2 datatype,<br />
                        column3 datatype,<br />
                        column4 datatype,<br />
                        .<br />
                        .<br />
                        .<br />
                        columnn datatype   <br />
                        CONSTRAINT constraint_name PRIMARY KEY (column1, column3)  <br />                     
                     ) 
                      
                        <br />
                </div> 
                <br />
                        
                The above method of creating a table creates a 'Primary Key' constraint on column1 and column3 at the table level 
                as shown. You give a name to this constraint.
                <br /> <br /> 

                <div class="codehighlight">
                    Alter table  tablename  <br />
                    Add Constraint Constraintname PRIMARY KEY (column1, column2...);  <br />                     
                     )                       
                        <br />
                </div> 
                <br />

                You can even create a constraint after the creation of the table by using the 'Alter' statement at the 
                table level as shown above. You give a name to this constraint.
                <br /><br /> 

                <div class="codehighlight">
                   
                    Alter table tablename Drop Constraint constraintname 
                    <br />
                </div> 
                <br />

                You can drop any of the constraints that you have defined by using the 'Alter Table' command with the 'Drop Constraint' option
                         as shown above.
                <br /><br />

                In SQL server, the following types of constraints are available: 
                <br />

                <ul>
                <li> Unique Constraints</li> 
                    <li>Primary Key Constraints</li>
                    <li> Foreign Key Constraints</li> 
                    <li>Check Constraints</li>
                    <li>Not Null Constraints</li>
                    <li>Default Constraints</li>
                </ul>
                <br />
                               
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLAlter.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLNotNullConstraint.aspx">Next Chapter »</a></div>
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

