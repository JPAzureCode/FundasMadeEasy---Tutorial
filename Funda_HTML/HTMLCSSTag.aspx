<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLCSSTag.aspx.cs" Inherits="Funda_HTML_HTMLCSSTag" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML CSS </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript" type="text/javascript">

        function RefreshParent() {

            document.getElementById('HTMLIframe').src = 'HTMLCSSTagExample1.html';
            document.getElementById('Iframe1').src = 'HTMLCSSTagExample2.html';
            document.getElementById('Iframe2').src = 'HTMLCSSTagExample3.html';
        }

        function RefreshParent1(Path) {

            document.getElementById('HTMLIframe').src = Path;
            document.getElementById('Iframe1').src = 'HTMLCSSTagExample2.html';
            document.getElementById('Iframe2').src = 'HTMLCSSTagExample3.html';
        }

        function RefreshParent2(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLCSSTagExample1.html';
            document.getElementById('Iframe1').src = Path;
            document.getElementById('Iframe2').src = 'HTMLCSSTagExample3.html';
        }

        function RefreshParent3(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLCSSTagExample1.html';
            document.getElementById('Iframe1').src = 'HTMLCSSTagExample2.html';
            document.getElementById('Iframe2').src = Path;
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLCSSTag.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLCSSTag.aspx"));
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
		
            <%--<h1 class="mainheading">Learn HTML <span class="style_h1"> - Attributes </span></h1><br />--%>            

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLHeadTag.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLAnchorTag.aspx">Next Chapter »</a></div>
            </div>
           
            <br />

            <div class="runtext15">
            <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML CSS </span></h2>

            <br />    
            Cascading Style Sheets (CSS) is a style sheet that is used to bring in different effects on the text of webpages.
            <br /><br />
            
            Cascading Style Sheets (CSS) is applicable to nearly all the HTML Tags. It is usually specified in name and value pair, 
            seperated by colon(:).
            <br /><br />
                          
            Following are the ways we can apply CSS to HTML Tags.<br />

            <ul type="square">
                <li>Inline - Using attribute "style" within the HTML Tag.</li>
                <li>Internal - Using HTML Tag &lt;style&gt; within the &lt;head&gt; Tag.</li>
                <li>External - Using CSS file. Linked by using &lt;link&gt; tag.</li>
            </ul>           
            
            <h2 class="subheading"> Inline CSS</h2><br />

            To apply CSS to a individual HTML Tag, we can use the "style" attribute. This technique of using the CSS is called the Inline method.

            <br /><br />

            <h2 class="subheading">HTML CSS Example - Change Color</h2>            
            <br />

            To change the font color in any HTML tag, using the "style" attribute.<br /><br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlCSSInline" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>
 
            <br />
            <asp:Button ID="btnHtmlCSSInline" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnHtmlCSSInline_Click" />
             

            <br /><br />

            <h2 class="subheading">HTML CSS Example - Change Font and Size</h2><br />

            Using the "style" attribute to change the Font and Size.

            <br /><br /> 
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlFontSize" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe1" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnHtmlFontSize" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnHtmlFontSize_Click" />
             
            <br /><br />             
            
            <h2 class="subheading">HTML with Internal CSS</h2><br />

            Using the &lt;style&gt; Tag to apply CSS targeted to few or all the HTML Tags in the webpage.

            <br /><br /> 
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlCSSInternal" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe2" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnHtmlCSSInternal" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnHtmlCSSInternal_Click" />
             
            <br /><br />             

            <h2 class="subheading">HTML with External CSS</h2><br />

            Applying CSS using the External file, is most widely used rather than applying it to each HTML Tag. By using an
            External file, it is easy to change the CSS and apply to all the webpages in a website.<br /><br />

            &lt;link&gt; tag is used to link to an external file style sheet.
             
            <br /><br />

            Example:<br />
            <div class="codehighlight">
            &lt;head&gt;
            &nbsp;&nbsp;&nbsp;&nbsp;&lt;link rel="stylesheet" type="text/css" href="newstyle.css"&gt;
            &lt;/head&gt;            
            </div>                             
             
            <br /><br /> 
           <%-- To Know about more HTML Tags reffer to <a href="#">Tags List</a>.<br /><br />--%>
             
            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLHeadTag.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLAnchorTag.aspx">Next Chapter »</a></div>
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
