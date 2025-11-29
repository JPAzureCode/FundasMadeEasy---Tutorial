<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="ADSQL_JOIN2TblUsingProducts.aspx.cs" Inherits="SQLInteractiveFundas_ADSQL_JOIN2TblUsingProducts" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>
    <title> SQL Tutorial, Interactive SQL SUBQUERY</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBannerAfterLogin("LearnerID", "http://www.FundasMadeEasy.com/SQLInteractiveFundas/ADSQL_JOIN2TblUsingProducts.aspx"));        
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Basic", "ADSQL_JOIN2TblUsingProducts.aspx"));                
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Medium", "ADSQL_JOIN2TblUsingProducts.aspx"));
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Advanced", "ADSQL_JOIN2TblUsingProducts.aspx"));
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
        			
		    <div style="clear:both;"></div>
           
            <br />


            <h1 class="mainheading">Learn From <span class="style_h1"> - Interactive SQL</span></h1>
            
            <br />

            <div class= "topic">
            <div class="Previous"><a class= "topic" href="ADSQL_PracticeSimpleSQL.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="ADSQL_JOIN2TblUsingEmployee.aspx">Next Chapter »</a></div>
            </div>
            <br />

           <h2 class="subheading"> SQL JOIN 2 Tables</h2> <br />

            <div class="runtext15">

            Here we are going to Join 2 Tables and Retrieve the data.
            There are two Tables "ProductDeliveryTBL" and "Product", these two tables will be joined
            using the Inner Join Clause. <br /><br />

            Below is shown the "ProductDeliveryTBL" table:            

            <br /><br />
            <div id="divProductDeliveryTBL" runat="server" ></div>
            <br />

            Below is shown the "Product" table:            

            <br /><br />
            <div id="divProduct" runat="server" ></div>
            <br />

            In the table named "ProductDeliveryTBL" , Column ProductID is the Foreign Key. <br />
            In the table named "Product" table, Column ProductID is the Primary Key. <br /><br />
            

            The data about ProductDesc and ProductPrice is not available in "ProductDeliveryTBL" table. It is available in the "Product" table.<br /><br />

            To get the Product Delivery data along with ProductDesc and ProductPrice using the SQL, we have to use the column "ProductID", 
            which is a common column in both the tables. Need to use this column "ProductID" to do Inner Join between the tables 
            "ProductDeliveryTBL" and "Product".<br /><br />
           
            The following SQL query acheives the above said task.<br /><br />            
            
            <b>Text Editor below has the SQL Query, click the "View Result" button, to see the result. </b>
            <br /><br />

            <div class="codehighlight">                    
                Select ProductDeliveryTBL.CustomerName, ProductDeliveryTBL.ProductID, Product.ProductDesc, Product.ProductPrice, ProductDeliveryTBL.DeliveryStatus <br />
                From ProductDeliveryTBL <br />
                Inner Join Product on Product.ProductID = ProductDeliveryTBL.ProductID
           </div>
            Note: For every ProductID in the ProductDeliveryTBL, the correct ProductDesc and ProductPrice is retrieved.
            <br /><br />

            </div> <!-- Closing div runtext15 -->
            <h2 class="subheading">SQL in Text Editor:</h2>    
            <br />            

            <asp:TextBox ID="txtSQLSelect" runat="server" TextMode="MultiLine" Columns="90"  class="sqlinputbox" Rows="10"></asp:TextBox>
            <br /><br />    
                
            <asp:Button ID="BtnSubmitForSelect" runat="server" Text="View Result" onclick="BtnSubmitForSelect_Click"/> 
            <br /><br />    
                    
            <h2 id="h2" runat="server" class="subheading">Resultset:</h2>

            <div runat="server" id="divGridViewResult" style="overflow-x: scroll;"  ></div>
            <br /><br />

            <div class= "topic">
            <div class="Previous"><a class= "topic" href="ADSQL_PracticeSimpleSQL.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="ADSQL_JOIN2TblUsingEmployee.aspx">Next Chapter »</a></div>
            </div>
            <br />

        
	    <%
	        //Top link HTML Code
            //Response.Write(objSQLLeftMenu.GoToTop());
        %>             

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
