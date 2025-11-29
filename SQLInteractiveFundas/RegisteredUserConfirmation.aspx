<%@ Page Language="C#" AutoEventWireup="true" CodeFile="RegisteredUserConfirmation.aspx.cs" Inherits="RegisteredUserConfirmation" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>
    <title> Registered User Confirmation </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <%--<script src="files/js/AC_RunActiveContent.js" type="text/javascript"></script>
    <script src="files/js/main.js" type="text/javascript"></script>--%>
</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;">

<form id="form2" runat="server">

<div id="top">
	<%
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();   
        Response.Write(objSQLFundasCommon.FundasTopBanner(""));        
	%>

<%--    <div style="height:25px;width:1100px;background-color: #D4D4CA">
    <div id="welcome" >
        <table>
            <tr>
                <td><b>Welcome: </b></td>
                <td><asp:Label ID="lblWelcomeName" runat="server" Text=""></asp:Label></td>
                
                <td><a href="LogOut.aspx"><b> Log Out <b></a></td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </div>
    </div> 
--%>    
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>	
    
    <div id="page">
		<!-- Ads -->
		<%
		    //Top Middle Row 3 AD's    
            //Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		%>
		
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("LogOut.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("LogOut.aspx"));
            %>		
            </div>

		<div id="main">		
            <br />
            <br />
            <center>
                <div class="runtext15">
                    "Registered Successfully, Check Your Email and Activate Your Account.<br />Welcome to the World of SQL."
                </div>
            </center>
            <br />
            <br />
            <center>
                <div class="runtext15">
                    "If You are not able to activate from your Email. Use the Link:<a href="ActivateAccount.aspx">Activate</a>.
                </div> 
            </center>



        <%
		    //Bottom Middle 2 AD's    
            //Response.Write(objSQLLeftMenu.BottomMiddle2ADs());
		%>	
		</div>
		
		<div id="rightTutLinks">
        <%
            //Response.Write(objSQLLeftMenu.RightMost3Boxes());
        %>
		
        <%
            //Response.Write(objSQLLeftMenu.MiddleWideSkyAD());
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

