<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="SQLInteractiveTemplate.aspx.cs" Inherits="SQLInteractiveFundas_SQLInteractiveTemplate" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>
    <title> SQL Tutorial, Interactive SQL Select Statement</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner(""));        
	%>
   
    <%--Welcome Message after Login--%>
    <div id="divWelcomeMessage" runat="server"></div>
    
    <% 
        //Top Bar Immediately after the Top Banner
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
  
	<div id="page">
        <!-- Ads -->
		<%
		    //Top Middle Row 3 AD's    
            Response.Write(objSQLLeftMenu.TopMiddle3ADs());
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Advanced", "LearnerDashBoard.aspx"));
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Medium", "LearnerDashBoard.aspx"));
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
                Response.Write(objSQLLeftMenu.GetSQLInteractiveMenu("Basic", "LearnerDashBoard.aspx"));                
            %>
            </td>
        </tr>
    </table> 
		</div> <!-- Closing div leftTutLinks -->

		<div id="main">			
            <h1 class="mainheading">Learn From <span class="style_h1"> - Interactive SQL</span></h1>
            
            <br />

            <div class="runtext14"> SQL SELECT Syntax</div> <br />

            <div class="runtext15">

            <div class="codehighlight">
            SELECT column_name(s) <br />
            FROM table_name <br />
            </div>
            
            <br />and<br />

            <div class="codehighlight">
            SELECT * FROM table_name
            </div>            
            <br />
        
             To retrieve all the Data from Table.<br />
            
                <div class="codehighlight">
                    Select * From table_name<br />                               
                </div> 
                <br /><br />
                
                <h2>Database Tables</h2>
            <br />
            
            A database contains usually one or more tables. Each table is identified by a name (e.g. "Customers" or "Employee"). Tables contain records (rows) with data.           
            <br /><br />
            Below is shown a "Customers" table:
            

            <br />
            <div id="divCustomerTBL" runat="server" ></div>
            <br />

            

                <h2 class="subheading">The Select Statement Example</h2><br />
        
             To retrieve all the Data from Table.<br />
                
             <div class="codehighlight">
             Select * from Customers ;
             </div>
             <br /><br />
                 
            
             Retrieve Customer with Name Fredrick Jhonson<br />

             <div class="codehighlight">
                     Select * from Customers <br /> 
                     where CustomerName ='Fredrick Jhonson';
             </div> 
                     <br /><br />
                 
             Retrieve Customers from USA <br />
                
             <div class="codehighlight">
                    Select * from Customers <br />
                    Where Country = 'USA'; 
             </div>         
                         <br />

            <b>Execute :</b>    <br />            
            <asp:TextBox ID="txtSQLSelect" runat="server" TextMode="MultiLine" Columns="90"  class="sqlinputbox"
                Rows="10"></asp:TextBox><br />    <br />    
                
            <asp:Button ID="BtnSubmitForSelect" runat="server" Text="View Result" onclick="BtnSubmitForSelect_Click"
                    /> <br />    <br />    
                    
            <h2 id="h2" runat="server">Data in the Table:</h2>
            <div runat="server" id="divGridViewResult" style="overflow-x: scroll;"  ></div><br /><br />
        
	    <%
	        //Top link HTML Code
            Response.Write(objSQLLeftMenu.GoToTop());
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
            Response.Write(objSQLLeftMenu.RightMost3Boxes());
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