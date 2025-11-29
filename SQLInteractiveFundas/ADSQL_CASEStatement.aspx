<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="ADSQL_CASEStatement.aspx.cs" Inherits="SQLInteractiveFundas_ADSQL_CASEStatement" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>
    <title> SQL Tutorial, Interactive SQL SUBQUERY and Case statement</title>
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
        //Response.Write(objSQLFundasCommon.FundasTopBanner());        

        Response.Write(objSQLFundasCommon.FundasTopBannerAfterLogin("LearnerID", "http://www.FundasMadeEasy.com/SQLInteractiveFundas/ADSQL_CASEStatement.aspx"));      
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Basic", "ADSQL_CASEStatement.aspx"));                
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Medium", "ADSQL_CASEStatement.aspx"));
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Advanced", "ADSQL_CASEStatement.aspx"));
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
            <div class="Previous"><a class= "topic" href="ADSQL_FindDuplicate.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="ADSQL_SubQuery_ProdDeliveryStat.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading"> Case statement and SUBQUERY.</h2> 
            <br />

            <div class="runtext15">

            Used SUBQUERY and Case statement to split a Column into two.
            <br />

            Below is shown the "ProfileInfo" table:            
            <br /><br />

            <div id="divProfileInfoTBL" runat="server" ></div>
            <br />

            <h2 class="subheading">SQL using Case statement and SUBQUERY</h2>
            <br /><br />

            In the "ProfileInfo" table the People Profiles Information is listed
            <br /><br />

            In the SQL Query the <a href="SQLDates.aspx">DATEDIFF</a> function is used to get the Age. 
            <br /><br />

            Here in the "ProfileInfo" table, the column PersonsSex contains only two values "Male" and "Female". 
            Using the Case statement we can split the PersonsSex column into "MaleCount" and "FemaleCount" columns.
            <br /><br />

            <b>Text Editor below has the SQL Query, click the "View Result" button, to see the result. </b>
            <br /><br />         
            
            <div class="codehighlight">
                Select DATEDIFF(yyyy, DateOfBirth, GETDATE()) as Age , <br />
                (Case When PersonsSex = 'Male' then 1 else 0 End) as MaleCount, <br />
                (Case When PersonsSex = 'Female' then 1 else 0 End) as FemaleCount <br />
                From ProfileInfo; <br />            
            </div> 
            <br />

            Note: The PersonsSex column is now split as "MaleCount" and "FemaleCount" columns.
            <br /><br />

            Above Query Executed Result: 
            <br />

            <div id="divPersonsSexTBL" runat="server" ></div>
            <br /><br />

            In the query shown below, the above query is used as a Table with alias "tbl" in the From clause.
            <br /><br />

            SQL Query to know how many males and females are born in an age group.
            <br /><br />
            
            <div class="codehighlight">                    
                Select tbl.Age, <br />                
                SUM(tbl.MaleCount) as MaleCount, <br />
                SUM(tbl.FemaleCount) as FemaleCount, <br />
                (SUM(tbl.MaleCount) + SUM(tbl.FemaleCount)) as TotalCount <br />
                From <br />
                ( <br />
                &nbsp;&nbsp; &nbsp;&nbsp;Select DATEDIFF(yyyy, DateOfBirth, GETDATE()) as Age , <br />
                &nbsp;&nbsp; &nbsp;&nbsp;(Case When PersonsSex = 'Male' then 1 else 0 End) as MaleCount, <br />
                &nbsp;&nbsp; &nbsp;&nbsp;(Case When PersonsSex = 'Female' then 1 else 0 End) as FemaleCount <br />
                &nbsp;&nbsp; &nbsp;&nbsp;From ProfileInfo <br />
                )as tbl <br />
                Group By tbl.Age;
           </div> 
           <br />

            Note: The from Clause uses the SUBQUERY that acts as a table with the alias name "tbl". 
                In the SUBQUERY Case Statements are used to seperate the MaleCount and FemaleCount.                
                Later the GROUP BY is used to get the sum of MaleCount and FemaleCount.
                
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
            <div class="Previous"><a class= "topic" href="ADSQL_FindDuplicate.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="ADSQL_SubQuery_ProdDeliveryStat.aspx">Next Chapter »</a></div>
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