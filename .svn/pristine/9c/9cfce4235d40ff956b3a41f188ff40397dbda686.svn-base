<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ActivateAccount.aspx.cs" Inherits="SQLInteractiveFundas_ActivateAccount" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>
    <title> Welcome to SQL Interactive </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <%--<script src="files/js/AC_RunActiveContent.js" type="text/javascript"></script>
    <script src="files/js/main.js" type="text/javascript"></script>--%>
</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;">

<form id="form1" runat="server">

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
    <center><h2>Activate Your Account</h2></center>
    <br />
    <center><asp:Label ID="lblErrorMsg" runat="server" Text="" ForeColor="#CC3300" Font-Bold="True"></asp:Label></center>
    <br />
    <table align="center" width="27%" cellpadding="5">
        <tr>
            <td><div class="runtext15">Activation Key : </div></td>
            <td>
                <asp:TextBox ID="txtActivationKey" runat="server" class="inputbox" size="35"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td colspan="2">&nbsp;</td>
        </tr>
        <tr>
            <td colspan="2" align="center">
                <asp:Button ID="btnActivateKey" runat="server" Text="Submit" 
                    onclick="btnActivateKey_Click" />
            </td>
        </tr>
    </table>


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

