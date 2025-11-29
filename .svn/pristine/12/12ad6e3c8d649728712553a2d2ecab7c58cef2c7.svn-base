<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="ADSQL_CountryBasedPercentage.aspx.cs" Inherits="SQLInteractiveFundas_ADSQL_CountryBasedPercentage" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>
    <title> SQL Tutorial, Interactive SQL Find Percentage</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBannerAfterLogin("LearnerID", "http://www.FundasMadeEasy.com/SQLInteractiveFundas/ADSQL_CountryBasedPercentage.aspx"));    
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Basic", "ADSQL_CountryBasedPercentage.aspx"));                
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Medium", "ADSQL_CountryBasedPercentage.aspx"));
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Advanced", "ADSQL_CountryBasedPercentage.aspx"));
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
            <div class="Previous"><a class= "topic" href="ADSQL_SubQuery_ProdDeliveryStat.aspx">« Previous Chapter</a></div>
            <%--<div class="movenext"><a class= "topic" href="ADSQL_CountryBasedPercentage.aspx">Next Chapter »</a></div>--%>
            </div>
            <br />

            <h2 class="subheading"> SQL Find Percentage</h2> 
            <br />

            <div class="runtext15">

            Usually there are more than one way of achieving the desired Resultset using SQL. 
            Here we show you two ways of achieveing the same result.
            <br /><br />

            SQL using subquery and the same result achieved using CROSS JOIN (Cartesian Product). 
            <br /><br />

            Below is shown the "Customers" table:            
            <br /><br />

            <div id="divCustomersTBL" runat="server" ></div>
            <br />

            <h2 class="subheading"> SQL using SUBQUERY</h2>
            <br />        
             
            To retrieve the count of customers in each country and also the percentage of customers country wise.
            <br />
            
            <div class="codehighlight">                    
                Select Cust.Country, COUNT(Cust.City) CountOfUsers, <br />
                ROUND(CONVERT(decimal, COUNT(Cust.Country))/ (Select count(Country) TotalCount From Customers), 4) * 100  Percentage <br />
                From Customers as Cust <br />
                GROUP BY Cust.Country  <br />
                ORDER BY Percentage DESC;
            </div> 
            <br />

            The above SQL Query will result in the following output.
            <br /><br />

            <div id="divIntermediateOutput" runat="server" ></div>
            <br /> 

            Note: The COUNT(Cust.Country) subquery is converted to decimal and later divided by the total count of Customers, which is an integer. Since
            we divide a decimal by an integer, we get the values in decimal. This is then multiplied by 100 to get the percentage.
            <br /><br />

            If you want to avoid so many decimal places being shown in the Percentage column, we can modify the above query as shown below to get
            the formatted output.
            <br /><br />

            <b>Text Editor below has the SQL Query, click the "View Result" button, to see the result. </b>
            <br /><br />         

            <div class="codehighlight"> 
                select tbl.Country, tbl.CountOfUsers, CONVERT(Varchar(10), <br />
                CONVERT(tinyint, tbl.Percentage)) + '%' Percentage <br />
                From <br />
                (   <br />                 
                    &nbsp;&nbsp;&nbsp;&nbsp;Select Cust.Country, COUNT(Cust.City) CountOfUsers, <br />
                    &nbsp;&nbsp;&nbsp;&nbsp;ROUND(CONVERT(decimal, COUNT(Cust.Country))/ (Select count(Country) TotalCount From Customers), 4) * 100  Percentage <br />
                    &nbsp;&nbsp;&nbsp;&nbsp;from Customers as Cust <br />
                    &nbsp;&nbsp;&nbsp;&nbsp;GROUP BY Cust.Country <br />
                ) as tbl <br />
                ORDER BY tbl.Percentage DESC; <br />
            </div> 
            <br />

            Note: The use of "CONVERT" Function on the "Percentage" column changes it to datatype tinyint. Hence in this mannner we avoid the zeroes. 
            We can then appended with "%" symbol.
            <br /><br />

            <h2 class="subheading">Above Query Result achieved using CROSS JOIN (Cartesian Product)</h2>
            <br />      

            Cartesian product is joining a table in a way that all the records of the first table is joined with each and every record of
            the other table. 
            <br /><br />

            You can see the cartesian product of the "Customers" table itself at work.
            <br /><br />
                      
            
            <div class="codehighlight">                    
                select tbl2.Country, tbl2.CountOfUsers, CONVERT(Varchar(10), <br />
                CONVERT(tinyint, tbl2.Percentage)) + '%' Percentage <br />
                From <br />
                (Select Cust.Country, COUNT(Cust.City) CountOfUsers, <br />
                ROUND(CONVERT(decimal, COUNT(Cust.Country))/ tbl1.TotalCount, 4) * 100  Percentage <br />
                <b>From Customers Cust <br />
                CROSS JOIN  (Select count(Country) TotalCount From Customers) as tbl1 </b><br />
                GROUP BY Cust.Country, tbl1.TotalCount ) as tbl2 <br />
                Order By tbl2.Percentage DESC; <br />
           </div> 
           <br />

            Note: The highligted code shows the CROSS JOIN to get the cartesian product. Later the cartesian product is used as a subquery 
            for formatting the output of the "Percentage" column.
            <br /><br />

            </div> <!-- Closing div runtext15 -->
            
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
            <div class="Previous"><a class= "topic" href="ADSQL_SubQuery_ProdDeliveryStat.aspx">« Previous Chapter</a></div>
            <%--<div class="movenext"><a class= "topic" href="ADSQL_CountryBasedPercentage.aspx">Next Chapter »</a></div>--%>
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
