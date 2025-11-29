<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ContactUs.aspx.cs" Inherits="AboutUs_ContactUs" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> Contact US</title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />
</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;">

<form id="form1" runat="server">

<div id="top">
	<%
        //Top Banner Image     
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/AboutUs/ContactUs.aspx"));        
	%>
	
    <% 
        //Top Bar Immediately after the Top Banner
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

        <%-- Required piece of html related to Alignment --%>
		<%--<div style="clear:both;"></div>--%>
		
		<div id="leftTutLinks">
            <%
                clsAboutUSPrivacyContact objAboutUSPrivacyContact = new clsAboutUSPrivacyContact();
                
                //Left Menu
                Response.Write(objAboutUSPrivacyContact.GetAboutUSLeftMenu("ContactUs.aspx"));
                objAboutUSPrivacyContact = null;
            %>
		</div>  <!-- Closing div leftTutLinks -->

		<div id="main">	
		    <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                //Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		    %>

            <%-- Required piece of html related to Alignment --%>
		    <div style="clear:both;"></div>
        		
            <br />
            <br />
            <center><h2 class="subheading"> Contact Us</h2></center>
            <br />
                <center>
                <asp:Label ID="lblErrorMsg" runat="server" Text="" ForeColor="#CC3300" Font-Bold="True"></asp:Label>
                </center>
            <br />
            <table border="0" width="65%" cellpadding="5" align="center">
                <tr>
                    <td><div class="runtext15">Name </div></td>
                    <td><asp:TextBox ID="txtContactName" runat="server" class="inputbox" Width="325px"></asp:TextBox></td>
                </tr>
                <tr>
                    <td><div class="runtext15">EmailID </div></td>
                    <td><asp:TextBox ID="txtContactEmailID" runat="server" class="inputbox" Width="325px"></asp:TextBox></td>
                </tr>
                <tr>
                    <td><div class="runtext15">Subject </div></td>
                    <td><asp:TextBox ID="txtSubject" runat="server" class="inputbox" Width="325px"></asp:TextBox></td>
                </tr>
                <tr>
                    <td><div class="runtext15">Your Message </div></td>
                    <td><asp:TextBox ID="txtContactMessage" runat="server" class="inputbox" Columns="51" 
                            Rows="7" TextMode="MultiLine"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td align="left">
                        <asp:Button ID="btnSubmit" runat="server" Text="Submit" 
                            onclick="btnSubmit_Click" /></td>
                </tr>
            </table>
            <br /><br />

        <%
		    //Bottom Middle 2 AD's    
            Response.Write(objSQLLeftMenu.BottomMiddle2ADs());
		%>			
		</div> <!-- Closing Div for main -->
		
		<div id="rightTutLinks">
        <%
            //Right Most 3 AD's
            //Response.Write(objSQLLeftMenu.RightMost3Boxes());
        %>
		
        <%
            //Flying in the Sky AD in the Middle of the webpage
            //Response.Write(objSQLLeftMenu.MiddleWideSkyAD());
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