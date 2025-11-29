<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HTMLEntities.aspx.cs" Inherits="Funda_HTML_HTMLEntities" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Entity </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLEntities.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLEntities.aspx"));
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
            <div class="Previous"><a class="topic" href="HTMLJavascript.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="WhatAfterHTML.aspx">Next Chapter » </a></div>
            </div>
            <br />

            <div class="runtext15">

            <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Entities </span></h2>
            <br />

            Some of the characters are reserved in HTML and XHTML.
            <br /><br />

            The usage of less than (<) and greater than (>) can not be used in html, since the browser will mistake them for html Tags.
            <br /><br />

            For using the less than (<) need to use laternative HTML Entity Name "&amp;lt;" or HTML Entity Number "&amp;#60;".
            <br /><br />

            For using the greater than (>) need to use laternative HTML Entity Name "&amp;gt;" or HTML Entity Number "&amp;#62;".
            <br /><br />

            For putting space in html we need to use the HTML Entity Name "&amp;nbsp;" or HTML Entity Number "&amp;#160;".<br />
            How many ever we use space character the browser will take only one space, need to use HTML Entity.
            <br /><br />

            <h2 class="subheading">HTML Entity Name and Entity Number </h2>
            <br />

<table cellpadding="3" border="1" width="75%" style="border-color: #086D9C; border-collapse:collapse;">
    <tr>
      <th class="tableheader">Result</th>
      <th class="tableheader">Description</th>
      <th class="tableheader">Entity Name</th>
      <th class="tableheader">Entity Number</th>
    </tr>
    <tr>
      <td class="tablerows">&nbsp;</td>
      <td class="tablerows">non-breaking space</td>
      <td class="tablerows">&amp;nbsp;</td>
      <td class="tablerows">&amp;#160;</td>
    </tr>
    <tr>
      <td class="tablerows">&#60;</td>
      <td class="tablerows">less than</td>
      <td class="tablerows">&amp;lt;</td>
      <td class="tablerows">&amp;#60;</td>
    </tr>
    <tr>
      <td class="tablerows">&gt;</td>
      <td class="tablerows">greater than</td>
      <td class="tablerows">&amp;gt;</td>
      <td class="tablerows">&amp;#62;</td>
    </tr>
    <tr>
      <td class="tablerows">&amp;</td>
      <td class="tablerows">ampersand</td>
      <td class="tablerows">&amp;amp;</td>
      <td class="tablerows">&amp;#38;</td>
    </tr>
    <tr>
      <td class="tablerows">&cent;</td>
      <td class="tablerows">cent</td>
      <td class="tablerows">&amp;cent;</td>
      <td class="tablerows">&amp;#162;</td>
    </tr>
    <tr>
      <td class="tablerows">&pound;</td>
      <td class="tablerows">pound</td>
      <td class="tablerows">&amp;pound;</td>
      <td class="tablerows">&amp;#163;</td>
    </tr>
    <tr>
      <td class="tablerows">&yen;</td>
      <td class="tablerows">yen</td>
      <td class="tablerows">&amp;yen;</td>
      <td class="tablerows">&amp;#165;</td>
    </tr>
    <tr>
      <td class="tablerows">&euro;</td>
      <td class="tablerows">euro</td>
      <td class="tablerows">&amp;euro;</td>
      <td class="tablerows">&amp;#8364;</td>
    </tr>
    <tr>
      <td class="tablerows">&sect;</td>
      <td class="tablerows">section</td>
      <td class="tablerows">&amp;sect;</td>
      <td class="tablerows">&amp;#167;</td>
    </tr>
    <tr>
      <td class="tablerows">&copy;</td>
      <td class="tablerows">copyright</td>
      <td class="tablerows">&amp;copy;</td>
      <td class="tablerows">&amp;#169;</td>
    </tr>
    <tr>
      <td class="tablerows">&#174;</td>
      <td class="tablerows">registered trademark</td>
      <td class="tablerows">&amp;reg;</td>
      <td class="tablerows">&amp;#174;</td>
    </tr>
    <tr>
      <td class="tablerows">&#8482;</td>
      <td class="tablerows">trademark</td>
      <td class="tablerows">&amp;trade;</td>
      <td class="tablerows">&amp;#8482;</td>
    </tr>
    </table>           

            </div>  <!-- closing runtext15 -->

            <br /><br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLJavascript.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="WhatAfterHTML.aspx">Next Chapter » </a></div>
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