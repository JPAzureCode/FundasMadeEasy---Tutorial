<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="ADSQL_SimpleJoinUsage.aspx.cs" Inherits="SQLInteractiveFundas_ADSQL_SimpleJoinUsage" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>
    <title> SQL Tutorial, Interactive SQL Simple JOIN</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBannerAfterLogin("LearnerID",""));    
	%>
   
    <%--Welcome Message after Login--%>
    <%--<div id="divWelcomeMessage" runat="server"></div>--%>
    
    <% 
        //Top Bar Immediately after the Top Banner
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
  
	<div id="page">
        <!-- Ads -->
		<%
		    //Top Middle Row 3 AD's    
            Response.Write(objSQLLeftMenu.TopMiddle3ADs("LearnerID"));	
		%>
		
        <%-- Required piece of html related to Alignment --%>
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
        <table border="0" cellpadding="0" width="100%">
        <tr>
            <td align="left" colspan="2">
                <table border="0">
                    <tr>
                        <td><asp:Image ID="Image3" runat="server" ImageUrl="Img/DownArrow.jpg" /></td>
                        <td><a href="javascript:MakeInVisible();toggle_visibility('block3','td3');" class="topnav1"> <font color="#66070F">SQL Advanced</font></a></td>
                    </tr>
                </table>
            
            
            </td>
        </tr>
        <tr> 
            <td id="td3">&nbsp;&nbsp;</td>
            <td>
            <%                
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Advanced", "ADSQL_SimpleJoinUsage.aspx"));
            %>            
            </td>
        </tr>
        <tr>
            <td align="left" colspan="2">
                <table border="0">
                    <tr>
                        <td><asp:Image ID="Image2" runat="server" ImageUrl="Img/DownArrow.jpg" /></td>
                        <td><a href="javascript:MakeInVisible();toggle_visibility('block2','td2');" class="topnav1"><font color="#66070F"> SQL Medium</font></a></td>
                    </tr>
                </table>
            
            
            </td>
        </tr>
        <tr> 
            <td id="td2">&nbsp;&nbsp;</td>
            <td>
            <%
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Medium", "ADSQL_SimpleJoinUsage.aspx"));
            %>
            </td>
        </tr>
        <tr>            
            <td align="left" colspan="2">
                <table border="0">
                    <tr>
                        <td><asp:Image ID="Image1" runat="server" ImageUrl="Img/DownArrow.jpg" /></td>
                        <td><a href="javascript:MakeInVisible();toggle_visibility('block1','td1');" class="topnav1"> <font color="#66070F">SQL Basic</font></a></td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr> 
            <td id="td1">&nbsp;&nbsp;</td>
            <td>
            <%
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Basic", "ADSQL_SimpleJoinUsage.aspx"));                
            %>
            </td>
        </tr>
    </table> 
		</div> <!-- Closing div leftTutLinks -->

		<div id="main">			
            <h1 class="mainheading">Learn From <span class="style_h1"> - Interactive SQL</span></h1>
            
            <br />

            <h2 class="subheading"> SQL Simple JOIN</h2> <br />

            <div class="runtext15">
            Usually there are more than one way of achieving the desired Resultset using SQL. 
            Here we show you two ways of achieveing the same result.<br /><br />

            SQL using simple INNER JOIN and the same result achieved using a SQL SUBQUERY. 
            Here we use 2 Tables Employee and Department Table.<br /><br />

            Below is shown the "Employees" table:            

            <br /><br />
            <div id="divEmployeesTBL" runat="server" ></div>
            <br />

            Below is shown the "Department" table:            

            <br /><br />
            <div id="divDepartmentTBL" runat="server" ></div>
            <br />


            <h2 class="subheading"> SQL using SUBQUERY</h2><br /><br />            
             
            Now we want to retrieve the Count of Employees for all the Departments, even those Departments with no Employees in them.<br />
            
            <div class="codehighlight">                    
                 Select D.DeptID, D.DeptName, <br /> 
                (Select COUNT(EmployeeID) from Employees <br />
                 Where Employees.DeptID = D.DeptID ) as EmployeeCount <br />
                 From Department D;
            </div> 
            <br /><br /> 

            <h2 class="subheading">Above Query Result achieved using INNER JOIN</h2><br /><br />            

            In the Employees table EmployeeID is the Primary Key and DeptID is the Foreign Key. <br /><br />

           
             Retrieve the Count of Employees for every Department.<br />
            
            <div class="codehighlight">                    
                Select Department.DeptID, Department.DeptName, COUNT(Employees.EmployeeID) as EmployeeCount <br />
                From Department <br />
                INNER JOIN Employees on Department.DeptID = Employees.DeptID <br />
                GROUP BY Department.DeptID, Department.DeptName;
           </div> 
            Note: Now you can see 5 records for Departments displayed. In the previous Query 6 records were displayed.
                  This is due to the fact that the SUBQUERY brings in all the Department and checks for Employees in all these Departments.
                  Since one Departments had no Employees in them, it returned a value of Zero.

            <br /><br />

            </div> <!-- Closing div runtext15 -->
            
            <b>Execute :</b>    <br />            
            <asp:TextBox ID="txtSQLSelect" runat="server" TextMode="MultiLine" Columns="90"  class="sqlinputbox"
                Rows="10"></asp:TextBox><br />    <br />    
                
            <asp:Button ID="BtnSubmitForSelect" runat="server" Text="View Result" onclick="BtnSubmitForSelect_Click"
                    /> <br />    <br />    
                    
            <h2 id="h2" runat="server" class="subheading">Resultset:</h2>
            <div runat="server" id="divGridViewResult" style="overflow-x: scroll;"  ></div><br /><br />
        
	    <%
	        //Top link HTML Code
            Response.Write(objSQLLeftMenu.GoToTop());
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
