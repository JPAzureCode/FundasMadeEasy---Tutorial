<%@ Page Language="C#" AutoEventWireup="true" CodeFile="JOINSUsageSQL.aspx.cs" Inherits="SQLInteractiveFundas_JOINSUsageSQL" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>
    <title> SQL Tutorial, Interactive SQL Joins </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css" />
    <link rel="stylesheet" type="text/css" href="../Styles/Site.css" />

    <!-- Javascript Menu for Interactive SQL Login-->
    <script src="../Javascript/myJavascriptMenu.js" type="text/javascript"></script>

</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;" onload="javascript:MakeOneVisible('block2','td2');">

<form id="form1" runat="server">

<div id="top">
	<%
	    //Top Banner Image   
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        Response.Write(objSQLFundasCommon.FundasTopBannerAfterLogin("LearnerID", "http://www.FundasMadeEasy.com/SQLInteractiveFundas/JOINSUsageSQL.aspx"));             
	%>
   
    <%--Welcome Message after Login--%>
    <%--<div id="divWelcomeMessage" runat="server"></div>--%>
    
    <% 
        //Top Bar Immediately after the Top Banner
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
  
	<div id="page">
		
        <%-- Required piece of html related to Alignment --%>
		<%--<div style="clear:both;"></div>--%>
		
		<div id="leftTutLinks">
        <table border="0" cellpadding="0" width="100%">
        <tr>            
            <td align="left" colspan="2">
                <table border="0">
                    <tr>
                        <td style="float:right"><a href="javascript:MakeInVisible();toggle_visibility('block1','td1');"><img id="Image1" style="height: 19px;" src="../Image/top_right_expand.png"></a></td>
                        <td style="float: left;"><a href="javascript:MakeInVisible();toggle_visibility('block1','td1');"><div class="mainmenu"> SQL Basic</div></a></td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr> 
            <td id="td1">&nbsp;&nbsp;</td>
            <td>
            <%
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Basic", "JOINSUsageSQL.aspx"));                
            %>
            </td>
        </tr>
        <tr>
            <td align="left" colspan="2">
                <table border="0">
                    <tr>
                        <td style="float:right"><a href="javascript:MakeInVisible();toggle_visibility('block2','td2');"><img id="Image2" style="height: 19px;" src="../Image/top_right_expand.png"></a></td>
                        <td style="float: left;"><a href="javascript:MakeInVisible();toggle_visibility('block2','td2');"><div class="mainmenu"> SQL Medium</div> </a></td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr> 
            <td id="td2">&nbsp;&nbsp;</td>
            <td>
            <%
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Medium", "JOINSUsageSQL.aspx"));
            %>
            </td>
        </tr>
        <tr>
            <td align="left" colspan="2">
                <table border="0">
                    <tr>
                        <td style="float: right;"><a href="javascript:MakeInVisible();toggle_visibility('block3','td3');"><img id="Image3" style="height: 19px;" src="../Image/top_right_expand.png"></a></td>
                        <td style="float: left;"><a href="javascript:MakeInVisible();toggle_visibility('block3','td3');"> <div class="mainmenu"> SQL Advanced</div></a></td>
                    </tr>
                </table>           
            </td>
        </tr>
        <tr> 
            <td id="td3">&nbsp;&nbsp;</td>
            <td>
            <%                
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Advanced", "JOINSUsageSQL.aspx"));
            %>            
            </td>
        </tr>
    </table> 
		</div> <!-- Closing div leftTutLinks -->

		<div id="main">			
            <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                Response.Write(objSQLLeftMenu.TopMiddle3ADs("LearnerID"));	
		    %>
		
            <%-- Required piece of html related to Alignment --%>
		    <div style="clear:both;"></div>

            <br />
            <h1 class="mainheading">Learn From <span class="style_h1"> - Interactive SQL</span></h1>
            
            <br />
            
            <div class= "topic">
            <div class="Previous"><a class= "topic" href="RANDUsageSQL.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="INNERJOINUsageSQL.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading"> SQL Joins </h2>

            <div class="runtext15">

            <br />
            SQL Joins are used to get data from two or more tables using the common values across the tables.<br />

            Tables are usually related to each other using Primary Key and Foreign Key.<br /><br />

            Primary Key is one or more columns that uniquely represent a record.<br />

            Foreign Key is a column that is a Primary key in other table.<br /><br />

            Joins are usually done using this Foreign Key and Primary Key to get related data. <br /><br />

            The data in the tables are stored using Primary Key and Foreign Key relation to avoid redundancy. <br />
            This is to avoid same data getting stored repeatedly in the tables and making it difficult to update.
            <br /><br />

            Below is shown the "Customers" table:            

            <br /><br />
            <div id="divCustomersTBL" runat="server" ></div>
            <br />

            In the Customer table "CustomerID" is the Primary Key that acts as a unique value. You can see that the "CustomerID" column value does not repeat.

            <br /><br />

            Below is shown the "Orders" table:            

            <br /><br />
            <div id="divOrdersTBL" runat="server" ></div>
            <br />

            In the Orders table the "OrderID" is the Primary Key. Here you can see that the "CustomerID" column is the Foreign Key.<br /><br />

            The Customer and the Orders table are related to each other using the Primary Key and Foreign Key relation.<br /><br />

            <h2 class="subheading"> Different Joins</h2>
            <br />

            <table border="0" width="15%" align="left" cellpadding="2">
                <tr>
                    <td><div class="tablerows">a.</div></td>
                    <td><div class="tablerows">Inner Join</div></td>
                </tr>
                <tr>
                    <td><div class="tablerows">b.</td>
                    <td><div class="tablerows">Left Join</div></td>
                </tr>
                <tr>
                    <td><div class="tablerows">c.</td>
                    <td><div class="tablerows">Right Join</div></td>
                </tr>
                <tr>
                    <td><div class="tablerows">d.</td>
                    <td><div class="tablerows">Full Join</div></td>
                </tr>
            </table>
            <br /><br /> <br /><br /> <br /><br /> <br />

            <div class= "topic">
            <div class="Previous"><a class= "topic" href="RANDUsageSQL.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="INNERJOINUsageSQL.aspx">Next Chapter »</a></div>
            </div>
            <br />
        
	    <%
	        //Top link HTML Code
            //Response.Write(objSQLLeftMenu.GoToTop());
        %>

             </div> <!-- Closing runtext15 -->

        <%
		    //Bottom Middle 2 AD's    
            Response.Write(objSQLLeftMenu.BottomMiddle2ADs());
		%>	
		</div> <!-- Closing div main -->
		
	    <div id="rightTutLinks">
        <%
            //Right Most 3 AD's
            Response.Write(objSQLLeftMenu.RightMost3Boxes("LearnerID"));
        %>
		
        <%
            //Flying in the Sky AD in the Middle of the webpage
            Response.Write(objSQLLeftMenu.MiddleWideSkyAD());
            objSQLLeftMenu = null;
        %>

		</div> <!-- Closing div rightTutLinks -->

		<div style="clear:both;"></div>
		
		<hr />
		<div id="footer">
			<br>
                
			<%
		        //If decide to put any footer Links use this Method	    
                Response.Write(objSQLFundasCommon.FundaFooterCode());
		    %>			
            
			<%
                //For Footer Text HTML
                Response.Write(objSQLFundasCommon.FooterTextCode());
                objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null; 	     
		     %>							
		</div> 
	</div> <!-- Closing div page -->
</div> <!-- Closing div top -->

</form>
</body>
</html>