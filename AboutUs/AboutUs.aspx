<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AboutUs.aspx.cs" Inherits="AboutUs_AboutUs" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> About US</title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/AboutUs/AboutUs.aspx"));        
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
                Response.Write(objAboutUSPrivacyContact.GetAboutUSLeftMenu("AboutUs.aspx"));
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
            <center><h2 style="color: black;"> About FundasMadeEasy.com</h2></center>
            <br />
            <div class="runtext15">

            FundasMadeEasy is fully free website. It has been created by professionals whose sole intent is to make it an online reference portal for people
            ranging from beginers to experts. It helps the whole spectra of IT Professionals as an online reference and reaffirming their concepts. It mainly serves
            as an online educational center for aspiring IT Professioanls, who are preparing to join the bandwagon. 
            <br /><br />

            Interactive SQL is the first of the many current technologies to be provided as a free tool for IT Professionals. We will be constantly updating 
            this Interactive SQL with new topics. We have done only a few tutorials so far and will be coming up with many more new technical tutorials.             

            <br /><br />
            FundasMadeEasy will be covering almost all technical areas by catering to queries faced by students to professionals. We will be coming up with
            more topics in technologies such as ASP.net, C#, HTML, CSS, PHP, Javascript etc shortly.
           
            </div>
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
