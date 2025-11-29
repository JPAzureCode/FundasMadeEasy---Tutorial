<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PrivacyPolicy.aspx.cs" Inherits="AboutUs_PrivacyPolicy" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> About Privacy Policy</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/AboutUs/PrivacyPolicy.aspx"));        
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
                Response.Write(objAboutUSPrivacyContact.GetAboutUSLeftMenu("PrivacyPolicy.aspx"));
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

            <div class="runtext15">

                <h2 class="subheading">About Privacy Policy</h2> 
                <br />

                Following statement describe the Privacy Statement for FundasMadeEasy.com
                <br /><br />
                
                <ul type="square" class="runtext15">
                    <li>We do collect personal information from our users, if they register for Interactive SQL.</li>
                    <li>IP Addresses are saved for statistics and diagnosis purposes only</li>
                    <li>Security settings protect the misuse of sensitive information</li>
                   <%-- <li>FundasMadeEasy do not create cookies to track users</li>--%>
                </ul>

                <h2 class="subheading">Personal User Information</h2>
                <br />

                FundasMadeEasy Collects the following Information:
                <br /><br />
                   
                <ul type="square" class="runtext15">
                    <li><b>First Name and LastName:</b> This is for our reference and to display the logged in User's name in Interactive SQL.</li>
                    <li><b>EmailID:</b> This is used as the LoginID for Interactive SQL and also to send any updates about FundasMadeEasy.com. 
                        We do not share EmailID with any other external party</li>
                    <li><b>City and Country:</b>This is for our reference only.</li>
                </ul>

                <br />

                Users are free to visit FundasMadeEasy, and navigate all its pages.
                Interactive SQL is also free to use, but users need to register, activate and login.
                <br /><br />
                 
            </div> <!-- Closing Div for runtext15 -->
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