<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="DistinctKeywordSQL.aspx.cs" Inherits="SQLInteractiveFundas_DistinctKeywordSQL" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>
    <title> SQL Tutorial, Interactive SQL SELECT DISTINCT Statement</title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <!-- Javascript Menu for Interactive SQL Login-->
    <script src="../Javascript/myJavascriptMenu.js"></script>

</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;" onload="javascript:MakeOneVisible('block1','td1');">

<form id="form1" runat="server">

<div id="top">
	<%
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        Response.Write(objSQLFundasCommon.FundasTopBannerAfterLogin("LearnerID", "http://www.FundasMadeEasy.com/SQLInteractiveFundas/DistinctKeywordSQL.aspx"));             
	%>

    <%--<div id="divWelcomeMessage" runat="server"></div>--%>

	<div id="topbar" align="left">
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>	
    </div>
	<div id="page">
						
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
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Basic", "DistinctKeywordSQL.aspx"));
                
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
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Medium", "DistinctKeywordSQL.aspx"));
                //objSQLLeftMenu = null;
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
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Advanced", "DistinctKeywordSQL.aspx"));
                //objSQLLeftMenu = null;
            %>            
            </td>
        </tr>
    </table> 
		</div>

		<div id="main">	       
		    <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                Response.Write(objSQLLeftMenu.TopMiddle3ADs("LearnerID"));	
		    %>		
						
		    <div style="clear:both;"></div>
        	
            <br />

            <h1 class="mainheading">Learn From <span class="style_h1"> - Interactive SQL</span></h1>

            <br />
            
            <div class= "topic">
            <div class="Previous"><a class= "topic" href="LearnerDashBoard.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="OrderByKeywordSQL.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">The SQL DISTINCT Statement</h2>
            <br />

            <div class="runtext15">

            The SQL DISTINCT keyword is used along with the SELECT statement to eliminate all the duplicate records and fetch only unique records.          
            <br /><br />

            <h2 class="subheading"> SQL DISTINCT Syntax</h2> 
            <br />
        
            <div class="codehighlight">
            SELECT DISTINCT column_name1,column_name2,column_name3 ...<br />
            FROM table_name
            </div>
            <br />                        

             <h2 class="subheading">The SQL DISTINCT Example</h2>
             <br />                                                        
            
             Below is shown the "Customers" table:            
            <br /><br />

            <div id="divCustomerTBL" runat="server" ></div>
            <br />

            <b>Type or Copy the SQL into the Text Editor, click the "View Result" button, to see the result. </b>
            <br /><br />         

             Retrieve all the unique countries from the Customers table. 
             <br /><br />
                
             <div class="codehighlight">
                    Select DISTINCT Country  from Customers;
             </div>    
             <br />

             Note: After execution, in the output you can see that no country name is repeated. Out of 8 records only 5 records are retrieved.   
             <br /><br />

             Retrieve all unique cities and countries from the Customers table 
             <br /><br />
                
             <div class="codehighlight">
                    Select DISTINCT Country, City  from Customers;
             </div>    
             <br />
             
             Note: After execution, in the output you can see only 6 records are retrieved.   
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
            <div class="Previous"><a class= "topic" href="LearnerDashBoard.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="OrderByKeywordSQL.aspx">Next Chapter »</a></div>
            </div>
            <br />			
             
        <%
            Response.Write(objSQLLeftMenu.GoToTop());
        %>
        </div><!-- Closing runtext15 -->
        <%
		    //Bottom Middle 2 AD's    
            Response.Write(objSQLLeftMenu.BottomMiddle2ADs());
		%>	
		</div> <!-- closing div main -->
		
		<div id="rightTutLinks">
        <%
            Response.Write(objSQLLeftMenu.RightMost3Boxes("LearnerID"));
        %>
		
        <%
            Response.Write(objSQLLeftMenu.MiddleWideSkyAD());
            objSQLLeftMenu = null;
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