<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="ADSQL_PracticeSimpleSQL.aspx.cs" Inherits="SQLInteractiveFundas_ADSQL_PracticeSimpleSQL" %>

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

    <%--<script language="javascript" >

        function ToggleVisibility(div) {

            var objdiv = document.getElementById(div);

            if (objdiv.style.display == 'block')
                objdiv.style.display = 'none';
            else
                objdiv.style.display = 'block';

        }
    </script>--%>

</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;" onload="javascript:MakeOneVisible('block3','td3');">

<form id="form1" runat="server">

<div id="top">
	<%
	    //Top Banner Image   
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        Response.Write(objSQLFundasCommon.FundasTopBannerAfterLogin("LearnerID", "http://www.FundasMadeEasy.com/SQLInteractiveFundas/ADSQL_PracticeSimpleSQL.aspx"));        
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Basic", "ADSQL_PracticeSimpleSQL.aspx"));                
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Medium", "ADSQL_PracticeSimpleSQL.aspx"));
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Advanced", "ADSQL_PracticeSimpleSQL.aspx"));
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
            <div class="Previous"><a class= "topic" href="HAVINGClauseUsageSQL.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="ADSQL_JOIN2TblUsingProducts.aspx">Next Chapter »</a></div>
            </div>
            <br />


            <h2 class="subheading"> Practice Simple SQL</h2> <br />

            <div class="runtext15">
            
            You will find 7 Questions.<br /><br />

            <b>You will be using these questions to check your SQL Strength, by typing in the SQL yourself in the texteditor shown below and click the "View Result" button
            to view the output.</b><br /><br />
            
            <%--Later check if your SQL is correct by clicking the "Get Solution" Link. <br /><br />--%>

            If you are new to SQL, we expect you to have gone through the 
            <a href="http://www.FundasMadeEasy.com/SQLInteractiveFundas/LearnerDashBoard.aspx">Interactive SQL Basic</a> and 
            <a href="http://www.FundasMadeEasy.com/SQLInteractiveFundas/JOINSUsageSQL.aspx">Interactive SQL Medium</a> webpages. <br /><br />          

            You will be using the Employee Table "EmpInfo" shown below, for this practice. 
            <br /><br />

            <div id="divEmployeesTBL" runat="server" ></div>
            <br />
                       
            <table border="0">
                <tr>
                    <td class="tablerows">1. Display the EmployeeName, Designation, Salary from the EmpInfo Table. </td>
                </tr>
                <tr>
                    <td class="tablerows">
                    <%--<a href="Javascript:ToggleVisibility('Q1');"><b>Get Solution</b></a> : --%>
                    <div id="Q1" class="codehighlight"> Select EmployeeName, Designation, Salary from  EmpInfo;</div>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                </tr>
                <tr class="tablerows">
                    <td class="tablerows">2. Display all the Employees who are from Madrid  </td>
                </tr>
                <tr>
                    <td class="tablerows">
                    <%--<a href="Javascript:ToggleVisibility('Q2');"><b>Get Solution</b></a> : --%>
                    <div id="Q2" class="codehighlight"> Select * From EmpInfo where City = 'Madrid';</div>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="tablerows">3. Display all the details for the Employees who are from London and Madrid  </td>
                </tr>
                <tr>
                    <td class="tablerows">
                    <%--<a href="Javascript:ToggleVisibility('Q3');"><b>Get Solution</b></a> :--%> 
                    <div id="Q3" class="codehighlight">Select * From EmpInfo where City in ('London', 'Madrid');</div>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="tablerows">4. Display all the details for the Employess who have salary 5000 and more  </td>
                </tr>
                <tr>
                    <td class="tablerows">
                    <%--<a href="Javascript:ToggleVisibility('Q4');"><b>Get Solution</b></a> :--%> 
                    <div id="Q4" class="codehighlight">Select * From EmpInfo where salary >= 5000;</div>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="tablerows">5. Display all the details for the Employees who have salary inbetween 3000 and 5500 </td>
                </tr>
                <tr>
                    <td class="tablerows">
                    <%--<a href="Javascript:ToggleVisibility('Q5');"><b>Get Solution</b></a> : --%>
                    <div id="Q5" class="codehighlight">Select * From EmpInfo where salary > 3000 and salary < 5500 ;</div>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="tablerows">6. Display all the details for the Employess Names starting with Mary </td>
                </tr>
                <tr>
                    <td class="tablerows">
                    <%--<a href="Javascript:ToggleVisibility('Q6');"><b>Get Solution</b></a> : --%>
                    <div id="Q6" class="codehighlight">Select * From EmpInfo where EmployeeName like 'Mary%';</div>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="tablerows">7. Display all the details of the Employees for the Designation Ending with Manager  </td>
                </tr>
                <tr>
                    <td class="tablerows">
                    <%--<a href="Javascript:ToggleVisibility('Q7');"><b>Get Solution</b></a> :--%> 
                    <div id="Q7" class="codehighlight">Select * From EmpInfo where Designation like '%Manager';</div>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                </tr>
            </table>
            <br />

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
            <div class="Previous"><a class= "topic" href="HAVINGClauseUsageSQL.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="ADSQL_JOIN2TblUsingProducts.aspx">Next Chapter »</a></div>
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
