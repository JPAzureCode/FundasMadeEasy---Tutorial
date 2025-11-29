<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="ADSQL_SubQuery_ProdDeliveryStat.aspx.cs" Inherits="SQLInteractiveFundas_ADSQL_SubQuery_ProdDeliveryStat" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>
    <title> SQL Tutorial, Interactive SQL INNER JOIN and Case statement</title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css" />
    <link rel="stylesheet" type="text/css" href="../Styles/Site.css" />

    <!-- Javascript Menu for Interactive SQL Login-->
    <script src="../Javascript/myJavascriptMenu.js" type="text/javascript"></script>

</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;" onload="javascript:MakeOneVisible('block3','td3');">

<form id="form1" runat="server">

<div id="top">
	<%
	    //Top Banner Image   
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        Response.Write(objSQLFundasCommon.FundasTopBannerAfterLogin("LearnerID", "http://www.FundasMadeEasy.com/SQLInteractiveFundas/ADSQL_SubQuery_ProdDeliveryStat.aspx"));      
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Basic", "ADSQL_SubQuery_ProdDeliveryStat.aspx"));                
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Medium", "ADSQL_SubQuery_ProdDeliveryStat.aspx"));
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Advanced", "ADSQL_SubQuery_ProdDeliveryStat.aspx"));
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
            <div class="Previous"><a class= "topic" href="ADSQL_CASEStatement.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="ADSQL_CountryBasedPercentage.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading"> INNER JOIN and Case statement.</h2> 
            <br />

            <div class="runtext15">

            You can use INNER JOIN and Case statement to split a column into two. 
            <br /><br />            

            Below is shown the "Product" table:            
            <br /><br />

            <div id="divProductTBL" runat="server" ></div>
            <br />

            Below is shown the "ProductDeliveryTBL" table:            
            <br /><br />

            <div id="divProductDeliveryTBL" runat="server" ></div>
            <br />

            <h2 class="subheading">SQL using INNER JOIN and Case statement</h2>
            <br />

            In the "Product" table, different products are listed. In "ProductDeliveryTBL" table, delivery status and the buyer names are listed.
            <br /><br />

            Here in the "ProductDeliveryTBL" table, the column DeliveryStatus contains only two values "Delivered" and "Not Delivered". 
            Using the Case statement we can split the DeliveryStatus column into "Delivered" and "Not Delivered" columns.
            <br /><br />

            <div class="codehighlight">
                Select ProductID, <br />
                (Case when DeliveryStatus = 'Delivered' then 1 else 0 end) as Delivered_Count, <br />
                (Case when DeliveryStatus = 'NotDelivered' then 1 else 0 end) as NotDelivered_Count <br />
                From ProductDeliveryTBL <br />
            </div>
            <br />

            Note: The DeliveryStatus column is now split as "Delivered_Count" and "NotDelivered_Count" columns.
            <br /><br /> 

            Above Query Executed Result: 
            <br /><br />

            <div id="divDeliveryStatusTbl" runat="server" ></div>
            <br />

            In the SQL Query shown below the above query is used as a table with alias "tbl" in the From clause.
            <br /><br /> 

            We can use this SQL Query shown below to know the "Delivered" and "NotDelivered" status of the products from the "ProductDeliveryTBL" table.
            <br /><br />

            <b>Text Editor below has the SQL Query, click the "View Result" button, to see the result. </b>
            <br /><br />         
            
            <div class="codehighlight">                    
                Select tbl.ProductID, P.ProductDesc, <br />
                SUM(tbl.Delivered_Count) as Delivered, <br />
                SUM(tbl.NotDelivered_Count) as NotDelivered <br />
                From<br />
                ( <br />
                &nbsp;&nbsp; &nbsp;&nbsp;Select ProductID, <br />
                &nbsp;&nbsp; &nbsp;&nbsp;(Case when DeliveryStatus = 'Delivered' then 1 else 0 end) as Delivered_Count, <br />
                &nbsp;&nbsp; &nbsp;&nbsp;(Case when DeliveryStatus = 'NotDelivered' then 1 else 0 end) as NotDelivered_Count <br />
                &nbsp;&nbsp; &nbsp;&nbsp;From ProductDeliveryTBL <br />
                ) as tbl <br />
                INNER JOIN Product as P on tbl.ProductID = P.ProductID <br />
                GROUP BY tbl.ProductID, P.ProductDesc <br />
                ORDER BY tbl.ProductID;
           </div>
           <br /> 

            Note: The From clause uses the SUBQUERY that acts as a table with alias name "tbl". 
                In the SUBQUERY, Case Statements are used to seperate the "Delivered" and "NotDelivered" Products.<br />
                Inner Join is used to join both the tables using Primary Key ProductID column from the "Product" Table 
                and Foreign Key ProductID column from the "ProductDeliveryTBL" table.
                Finally GROUP BY clause is used to get the sum of "Delivered" and "NotDelivered" Products.
                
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
            <div class="Previous"><a class= "topic" href="ADSQL_CASEStatement.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="ADSQL_CountryBasedPercentage.aspx">Next Chapter »</a></div>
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