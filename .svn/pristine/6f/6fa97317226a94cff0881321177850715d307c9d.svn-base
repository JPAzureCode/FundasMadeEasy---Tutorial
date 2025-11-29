<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="UNIONUsageSQL.aspx.cs" Inherits="SQLInteractiveFundas_UNIONUsageSQL" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>
    <title> SQL Tutorial, Interactive SQL UNION</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBannerAfterLogin("LearnerID", "http://www.FundasMadeEasy.com/SQLInteractiveFundas/UNIONUsageSQL.aspx"));          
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Basic", "UNIONUsageSQL.aspx"));                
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Medium", "UNIONUsageSQL.aspx"));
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Advanced", "UNIONUsageSQL.aspx"));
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
            <div class="Previous"><a class= "topic" href="FULLJOINUsageSQL.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="GROUPBYUsageSQL.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading"> SQL UNION</h2> 

            <div class="runtext15">

            <br />

            The UNION is used to merge two or more tables having the same column names.
            <br /><br />

            The Select statements used should have the same column names and the column names should be retrieved in the same order. 
            Also the datatype for the columns should be the same in both the tables.
            <br /><br />

            <h2 class="subheading">SQL UNION Syntax</h2>
            <br />

             <div class="codehighlight">
                SELECT column_name1, column_name2..  <br />
                FROM table1 <br />
                UNION <br />
                SELECT column_name1, column_name2..  <br />
                FROM table2
             </div>              
             <br />

             Note: The executed result will show only distinct values only. To get duplicate values you need to use UNION ALL keyword.
             <br /><br />

            <h2 class="subheading">SQL UNION ALL Syntax</h2>
            <br />

             <div class="codehighlight">
                SELECT column_name1, column_name2.. <br />
                FROM table1 <br />
                UNION ALL <br />
                SELECT column_name1, column_name2.. <br />
                FROM table2
             </div>              
             <br />

            Note: The executed result will show all the duplicate values.
            <br /><br />

            Below is shown the "Customers_USA" table:            
            <br /><br />

            <div id="divCustomersUSATBL" runat="server" ></div>
            <br />

            Below is shown the "Customers_Australia" table:            
            <br /><br />

            <div id="divCustomersAustraliaTBL" runat="server" ></div>
            <br />

            <h2 class="subheading">SQL UNION Example</h2>            
            <br />
        
             To merge tables with records from Customers_USA and Customers_Australia.  All the unique records from 
             both the tables are retrieved.
             <br /><br />

            <b>Text Editor below has the SQL Query, click the "View Result" button, to see the result. </b>
            <br /><br />         
            
            <div class="codehighlight">                    
                Select Customers_USA.CustomerName, Customers_USA.EmailID <br />
                from Customers_USA <br />
                UNION <br />
                Select Customers_Australia.CustomerName, Customers_Australia.EmailID <br />
                from Customers_Australia
            </div> 
            <br />

            Note: The executed result contains only 6 records.
            <br /><br />

             To merge tables with records from Customers_USA and Customers_Australia.  The Executed Result will contain only Unique Records.
             <br /><br />
            
            <div class="codehighlight">                    
                Select Customers_USA.CustomerName, Customers_USA.EmailID <br />
                from Customers_USA <br />
                UNION ALL<br />
                Select Customers_Australia.CustomerName, Customers_Australia.EmailID <br />
                from Customers_Australia
            </div> 
            <br />

            Note: The Executed Result contains only 8 records
            <br /><br />

            <h2 class="subheading">SQL in Text Editor:</h2>    
            <br />            

            <asp:TextBox ID="txtSQLSelect" runat="server" TextMode="MultiLine" Columns="90"  class="sqlinputbox" Rows="10"></asp:TextBox>
            <br /><br />    
                
            <asp:Button ID="BtnSubmitForSelect" runat="server" Text="View Result" onclick="BtnSubmitForSelect_Click" /> 
            <br /><br />    
                    
            <h2 id="h2" runat="server" class="subheading">Resultset:</h2>

            <div runat="server" id="divGridViewResult" style="overflow-x: scroll;"  ></div>
            <br /><br />

            <div class= "topic">
            <div class="Previous"><a class= "topic" href="FULLJOINUsageSQL.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="GROUPBYUsageSQL.aspx">Next Chapter »</a></div>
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