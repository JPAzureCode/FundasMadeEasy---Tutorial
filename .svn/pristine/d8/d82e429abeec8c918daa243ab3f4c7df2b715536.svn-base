<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLCreateIndex.aspx.cs" Inherits="SQLInteractiveFundas_SQLCreateIndex" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Create Index </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLCreateIndex.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLCreateIndex.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLCreateIndex.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLDefaultConstraint.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLIdentity.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Tutorial - Indexes</h2>
            <br />

            <div class="runtext15">
                 
                &#39;Indexes&#39; are a means of accessing records in a table in a faster manner without having to read the whole table.<br /><br />

                <h2 class="subheading">Indexes</h2>
                <br />

                The &#39;Indexes&#39; behave as a pointer to where the record is kept in a table. This is similar to the inverted tree 
                structure. Placing indexes on a table help up speed up data retrieval. Without having an index, SQL Server would need 
                to read through all of the data ina  table in order to find the rows that satisfy the query. Indexes can be created on a single 
                column or on a combination of columns.<br />               
                <br />

                <h2 class="subheading">SQL &#39;Indexes&#39; Syntax</h2> <br />
                
                <div class="codehighlight">
                    Create Index indexname <br />  
                    On tablename (columnname)
                      
                        <br />
                </div>                       
                <br /> 

                <h2 class="subheading">The Index Example</h2>
                <br />   
                                        
                <div class="codehighlight">
                    Create Index EmpIndex <br />  
                    On Employees (EmployeeID)
                        <br />
                </div>                    
                             
                <br />

                <div class="codehighlight">
                   
                      Drop index indexname; 
                        <br />
                 </div> 
                 <br />

                 You can also delete any of the indexes that you have defined by using the above 'Drop Index' option.
                 <br /> 
                 <br />

                 In SQL server, the following types of indexes are available: 
                  <br /> 

                    <ul>
                    <li> Clustered Index</li> 
                     <li>Non Clustered Index</li>                    
                </ul>
                <br />           
               
        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLDefaultConstraint.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLIdentity.aspx">Next Chapter »</a></div>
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
