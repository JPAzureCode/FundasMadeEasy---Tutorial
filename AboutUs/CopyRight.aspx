<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CopyRight.aspx.cs" Inherits="AboutUs_CopyRight" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title>Copyright Information</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/AboutUs/CopyRight.aspx"));        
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
                Response.Write(objAboutUSPrivacyContact.GetAboutUSLeftMenu("CopyRight.aspx"));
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

            By using FundasMadeEasy you hereby agree to the following:

            <h2 style="color: black;">Copyright Information</h2> 
            <br />

            FundasMadeEasy.com owns all the pages and graphics on this web site.
            <br /><br />

            The Users shall not redistribute or reproduce in any way, shape, or form without the written permission of FundasMadeEasy.com.
            pages, code or other content from FundasMadeEasy.com.
            <br /><br />

            Failure to do so is a violation of copyright laws.
            <br /><br />
            
            All the logos and trademarks on the site are properties of their respective owners.
            <br /><br />

            <h2 style="color: black;">Linking to FundasMadeEasy</h2>
            <br />
            
            Any Web site may link to any of the pages on FundasMadeEasy. However, pages from FundasMadeEasy may not be embedded in a 
            frame from the referring site, without the written permission of FundasMadeEasy.com.
            <br /><br />

            <h2 style="color: black;">Warranties</h2>
            <br />

            FundasMadeEasy is provided without warranty of any kind. There are no guarantees that use of the site will not be subject to interruptions, 
            hours of availability. All direct or indirect risk related to the use of the website depends entirely on the users and FundasMadeEasy.com is not responsible. 
            All code provided by FundasMadeEasy are provided as examples without warranties to performance, fitness, merchantability, 
            and/or any other warranty (whether expressed or implied). FundasMadeEasy makes no warranty to the results that may be obtained from the use of website.
            If at any point of time the user is dissatisfied or has a difference of opinion 
            with the contents of the website, your only option is to discontinue the use of FundasMadeEasy.com.
            <br /><br />
            
            Inaccuracies or errors may be present in FundasMadeEasy.com. 
            No guarantees regarding the accuracy of the site or its contents is provided by FundasMadeEasy.com. 
            If such errors or inaccurate content are found on this site, please contact us so these can be corrected.
            <br /><br />

            To contact us, use this link: <a href="ContactUs.aspx">Contact Us</a>
            <br /><br />
            
            <h2 style="color: black;">Linked Sites</h2>
            <br />

            FundasMadeEasy contains links to other sites. FundasMadeEasy.com is not responsible 
            for any content that appears on these linked sites.
            <br /><br />

            <h2 style="color: black;">User Agreement</h2>
            <br />

            While using this web site, you agree to have read and accepted all the information on this page.
            <br /><br />
            <br />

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