<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="WildCardUsageSQL.aspx.cs" Inherits="SQLInteractiveFundas_WildCardUsageSQL" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>
    <title> SQL Tutorial, Interactive SQL Wildcards</title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css" />
    <link rel="stylesheet" type="text/css" href="../Styles/Site.css" />

    <!-- Javascript Menu for Interactive SQL Login-->
    <script src="../Javascript/myJavascriptMenu.js" type="text/javascript"></script>

</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;" onload="javascript:MakeOneVisible('block1','td1');">

<form id="form1" runat="server">

<div id="top">
	<%
	    //Top Banner Image   
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        Response.Write(objSQLFundasCommon.FundasTopBannerAfterLogin("LearnerID", "http://www.FundasMadeEasy.com/SQLInteractiveFundas/WildCardUsageSQL.aspx"));           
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Basic", "WildCardUsageSQL.aspx"));                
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Medium", "WildCardUsageSQL.aspx"));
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Advanced", "WildCardUsageSQL.aspx"));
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
            <div class="Previous"><a class= "topic" href="LikeKeywordSQL.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="INOperatorUsageSQL.aspx">Next Chapter »</a></div>
            </div>
            <br />
            
            <h2 class="subheading"> SQL Wildcards</h2> <br />

            <div class="runtext15">

            SQL Wildcards are used widely to search for records in database tables. It is used as a substitute 
            for one or more characters in the search.
            <br />
            <br />
            SQL Wildcards are used along with the Like operator in the Where clause.<br /><br />

            <div class="runtext14"> SQL Wildcards can be used with the options given in the table below</div> <br />

            <table border="1" width="75%" cellpadding="5" style="border-color: #086D9C;border-collapse:collapse;">
                <tr class="tableheader">
                    <td width="35%" class="tablerows">Wildcard</td>
                    <td width="65%" class="tablerows">Description</td>
                </tr>
                <tr>
                    <td class="tablerows">%</td>
                    <td class="tablerows">Used instead of one or more characters </td>
                </tr>
                <tr>
                    <td class="tablerows">_</td>
                    <td class="tablerows">Used instead of one character</td>
                </tr>
                <tr>
                    <td class="tablerows">[characters]</td>
                    <td class="tablerows">Provide a list that may be one or more characters</td>
                </tr>
                <tr>
                    <td class="tablerows">[^characters]</td>
                    <td class="tablerows">Provide the list of charecters to omit</td>
                </tr>
            </table>

            <br />

            <h2 class="subheading">SQL Wildcard Example</h2>                       
            <br />

            Below is shown the "Customers" table:
            <br /><br />

            <div id="divCustomerTBL" runat="server" ></div>
            <br />

            <b>Type or Copy the SQL into the Text Editor, click the "View Result" button, to see the result. </b>
            <br /><br />         

            To retrieve records from the Customers table with EmailID column having "yahoo" in it.
            <br /><br />

            <div class="codehighlight">
                Select * from Customers<br /> 
                where EmailID like '%yahoo%';
            </div>            
            <br />

            To retrieve records from Customers table with Country column that has first two charecters as "US".
            <br /><br />

            <div class="codehighlight">
                Select * from Customers <br />
                where Country like 'US_';
            </div>            
            <br />
        
             To retrieve all the records from the Customers table, where the City column name has second and fifth alphabets as any charecter.
             <br /><br />
            
            <div class="codehighlight">
                SELECT * FROM Customers <br />
                WHERE City LIKE 'N_wJ_rsy';                             
            </div> 
            <br />
                                   
             To retrieve all the records from the Customers table, where the City column name starts with "N" or "B".
             <br /><br />
                
             <div class="codehighlight">
                Select * from Customers<br />
                where City like '[NB]%';
             </div>
             <br />                 
            
             To retrieve all the records from the Customers table, where the City column name does not start with "N" or "B".
             <br /><br />

             <div class="codehighlight">
                Select * from Customers where City like '[^NB]%';          
             </div> 
             <br />

            <h2 class="subheading">SQL in Text Editor:</h2>    
            <br />            

            <asp:TextBox ID="txtSQLSelect" runat="server" TextMode="MultiLine" Columns="90"  class="sqlinputbox" Rows="10"></asp:TextBox>
            <br /><br />    
                
            <asp:Button ID="BtnSubmitForSelect" runat="server" Text="View Result" onclick="BtnSubmitForSelect_Click" /> 
            <br /><br />    
                    
            <h2 id="h2" runat="server" class="subheading">Resulset:</h2>

            <div runat="server" id="divGridViewResult" style="overflow-x: scroll;"  ></div>
            <br /><br />

            <div class= "topic">
            <div class="Previous"><a class= "topic" href="LikeKeywordSQL.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="INOperatorUsageSQL.aspx">Next Chapter »</a></div>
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