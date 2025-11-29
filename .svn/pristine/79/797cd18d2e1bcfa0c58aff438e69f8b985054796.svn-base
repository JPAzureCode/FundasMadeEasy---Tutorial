<%@ Page Language="C#" AutoEventWireup="true" CodeFile="WhatAfterHTML.aspx.cs" Inherits="Funda_HTML_WhatAfterHTML" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> What After HTML </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css" />
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript">

        function RefreshParent(Path) {

            if (Path != '')
                document.getElementById('HTMLIframe').src = Path;
            else
                document.getElementById('HTMLIframe').src = 'HTMLHomeExample1.html';
        }

    </script>

</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;">

<form id="form1" runat="server">

<div id="top">
	<%
        //Top Banner Image     
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/WhatAfterHTML.aspx"));        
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
                clsHTMLFundasMenu objHTMLFUndasMenu = new clsHTMLFundasMenu();
                
                //Left Menu
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("WhatAfterHTML.aspx"));
                objHTMLFUndasMenu = null;
            %>
		</div>  <!-- Closing div leftTutLinks -->

		<div id="main">	
            <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		    %>		

            <div style="clear:both;"></div>

            <br />

            <%--<h1 class="mainheading">Learn From - <span class="style_h1"> HTML Tutorial</span></h1>--%>
            <!-- Error message from other pages -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLEntities.aspx">« Previous Chapter</a></div>
            <%--<div class="movenext"><a class="topic" href="HTMLIntroduction.aspx">Next Chapter » </a></div>--%>
            </div>
            <br />

            <div class="runtext15">

            <h2 class="subheading">HTML Tutorial<span class="style_h1"> - Summary </span></h2>
            <br />
             
            HTML is a markup language and can be easily created using a text file. If you use the html Tags discussed in the tutorial
            you can create your own website. You can write your own text, add graphics, create links etc.
            <br /><br />

            Remember that the HTML is the basics in creating webpages. It is not only used in the webpages with extension .html or .htm, it
            is used in all webpage creators with extension .aspx, .php etc. In short all the webpages use HTML, it may be of any extension.
            It is to be noted that webpages with extension .aspx, .php etc are used to do server side processing, like accessing database or writing 
            to a file.
            <br /><br />

            It should be very clear that learning the HTML is the first step in conquering the Internet World.
            <br /><br />

            <h2 class="subheading">What Next After HTML</h2>
            <br />

            After learning HTML, you have to learn the CSS and Javascript.
            <br /><br />
            
            CSS is used to format the webpage and in creating a layout. It is usually a file that exists seperately and acts as a central location from 
            which the formating and layout of the website can be controlled.
            <br /><br />

            Javascript adds to the dynamic effects that can be created on the webpage. It reacts to the events and make it more user friendly interface.
            This is easy to learn and execute, to give very desired effects, making the webpage more dynamic. This Javascript is widely used as it  
            is supported by almost all web browsers.
            <br /><br />

            If you have finished learning the HTML, CSS and Javascript. Then you have to learn SQL that is used in accessing the Database. Later use your SQL skills
            in servrside webpage creators like ASP.net, PHP etc. and create web applications that store data and rerieve them in the form of reports.
            <br /><br />

            We may not have tutorials on CSS, Javascript, ASP.net and PHP, it is our goal to have a tutorial that teaches all these. We will be creating these tutorials 
            soon.
            <br /><br />
            
            <h2 class="subheading">Hosting Your Own Website</h2>
            <br />

            It is very easy to host your website. Need to choose the best hosting service provider according to your need from many of the hosting providers. Do your research
            on the internet on your requirement and your budget.
            <br /><br />

            All the service providers will provide you with unlimited space that will be more than sufficient for your website. They usually offer database support to
            create websites that needs data to be stored and retrieved. Usually web applications that require less interaction with database can use the free 
            of cost databases. The web applications that are expected to have lot of data storage and retrieval may need a payed database with dedicated servers.
            <br /><br />

            You may be tempted to think, it would be easy to host a server from your home, its not that easy. You will need a 24 hour internet connection and redundant 
            power supply. If you come up with internet and power supply, you have to buy softwares that will be usually working out costlier than any service provider.
            <br /><br />             

            </div>  <!-- closing runtext15 -->

            <br /><br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLEntities.aspx">« Previous Chapter</a></div>
            <%--<div class="movenext"><a class="topic" href="HTMLIntroduction.aspx">Next Chapter » </a></div>--%>
            </div>
            <br />

        <%
		    //Bottom Middle 2 AD's    
            Response.Write(objSQLLeftMenu.BottomMiddle2ADs());
		%>			
		</div> <!-- Closing Div for main -->
		
		<div id="rightTutLinks">
        <%
            //Right Most 3 AD's
            Response.Write(objSQLLeftMenu.RightMost3Boxes());
        %>
		
        <%
            //Flying in the Sky AD in the Middle of the webpage
            Response.Write(objSQLLeftMenu.MiddleWideSkyAD());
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