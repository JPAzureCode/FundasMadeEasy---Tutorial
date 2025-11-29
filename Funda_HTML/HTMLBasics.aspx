<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLBasics.aspx.cs" Inherits="Funda_HTML_HTMLBasics" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Basics </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css" />
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript" type="text/javascript">

        function RefreshParent() {

            document.getElementById('HTMLIframe').src = 'HTMLBasicsHeadingExample1.html';
            document.getElementById('Iframe1').src = 'HTMLBasicsParaExample2.html';
            document.getElementById('Iframe2').src = 'HTMLBasicsDivExample3.html';
            document.getElementById('Iframe3').src = 'HTMLBasicsLinksExample4.html';
            document.getElementById('Iframe4').src = 'HTMLBasicsImagesExample5.html';
        }

        function RefreshParent1(Path) {

            document.getElementById('HTMLIframe').src = Path;
            document.getElementById('Iframe1').src = 'HTMLBasicsParaExample2.html';
            document.getElementById('Iframe2').src = 'HTMLBasicsDivExample3.html';
            document.getElementById('Iframe3').src = 'HTMLBasicsLinksExample4.html';
            document.getElementById('Iframe4').src = 'HTMLBasicsImagesExample5.html';
        }

        function RefreshParent2(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLBasicsHeadingExample1.html';
            document.getElementById('Iframe1').src = Path;
            document.getElementById('Iframe2').src = 'HTMLBasicsDivExample3.html';
            document.getElementById('Iframe3').src = 'HTMLBasicsLinksExample4.html';
            document.getElementById('Iframe4').src = 'HTMLBasicsImagesExample5.html';
        }

        function RefreshParent3(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLBasicsHeadingExample1.html';
            document.getElementById('Iframe1').src = 'HTMLBasicsParaExample2.html';
            document.getElementById('Iframe2').src = Path;
            document.getElementById('Iframe3').src = 'HTMLBasicsLinksExample4.html';
            document.getElementById('Iframe4').src = 'HTMLBasicsImagesExample5.html';
        }

        function RefreshParent4(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLBasicsHeadingExample1.html';
            document.getElementById('Iframe1').src = 'HTMLBasicsParaExample2.html';
            document.getElementById('Iframe2').src = 'HTMLBasicsDivExample3.html';
            document.getElementById('Iframe3').src = Path;
            document.getElementById('Iframe4').src = 'HTMLBasicsImagesExample5.html';
        }

        function RefreshParent5(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLBasicsHeadingExample1.html';
            document.getElementById('Iframe1').src = 'HTMLBasicsParaExample2.html';
            document.getElementById('Iframe2').src = 'HTMLBasicsDivExample3.html';
            document.getElementById('Iframe3').src = 'HTMLBasicsLinksExample4.html';
            document.getElementById('Iframe4').src = Path;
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLBasics.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLBasics.aspx"));
                objHTMLFUndasMenu = null;
            %>
		</div>  <!-- Closing div leftTutLinks -->

		<div id="main">			
            <%--<h1 class="mainheading">Learn From - <span class="style_h1"> HTML Basics</span></h1><br />--%>
            <!-- Error message from other pages -->
		    <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		    %>

            <div style="clear:both;"></div>

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLIntroduction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLAttributes.aspx">Next Chapter » </a></div>
            </div>

            <br />

            <div class="runtext15">

            <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Basics </span> </h2><br />

            Here we are covering the most basic HTML that are used extensively in any webpage.            
            <br /><br />

            <h2 class="subheading">HTML Heading</h2>            
            <br />           
            
            The Tags &lt;h1&gt; to &lt;h6&gt are used for making heading. You can use these 6 tags based on the text size required. 
            <br /><br />

            <b>HTML Heading Example.</b> <br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHeadingHtmlCode" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnHeadingSubmit" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnHeadingSubmit_Click" />

            <br /><br />

            <h2 class="subheading">HTML Paragraphs</h2>            
            <br />

            For creating paragraph in HTML document use the &lt;p&gt; tag.
            
            <br /><br />

            <b>HTML Paragraphs Example.</b> <br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtParagraphHtmlCode" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe1" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>
            
            <br />
            <asp:Button ID="btnParagraphSubmit" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnParagraphSubmit_Click" />

            <br /><br />
                
            <h2 class="subheading">HTML Div Tag</h2>            
            <br />

            The &lt;div&gt; Tag is used in HTML mainly for applying styles on certain portion of the text in the webpage. 
            
            <br /><br />

            <b>HTML Div Example.</b> <br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtDivHtmlCode" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe2" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>
            
            <br />
            <asp:Button ID="btnDivSubmit" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnDivSubmit_Click" />
            
            <br /><br />
                         
            <h2 class="subheading">HTML Links</h2>            
            <br />           

            To link different webpages we use a Tag &lt;a&gt;. This is the Tag widely used to link webpages, not only HTML webpages.
            Here the href is an attribute that uses link address to load the webpage in the internet browser. 
            <br /><br />

            <b>HTML Links Example.</b> <br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtLinksHtmlCode" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe3" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnLinksSubmit" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnLinksSubmit_Click" />

            <br /><br />
               
            <h2 class="subheading">HTML Images</h2>            
            <br /> 

            The &lt;img&gt; tag is used in HTML to load the Image in the internet browser. The src attribute is used to provide the image file name and
            the size can be provided using the width and height.            
            <br /><br />       

            <b>HTML Images Example.</b> <br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtImagesHtmlCode" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe4" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnImagesSubmit" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnImagesSubmit_Click" />
             
            <br /><br />

            The HTML Examples are simple to demonstrate the HTML Tags usage. If you are planning to create your own website using HTML, you have started your Journey.
            You have to get used to the HTML Tags so you need to practice. We have shown HTML examples in Text Editors so that you can practice by changing the HTML.

            <br /><br />

            </div>  <!-- closing runtext15 -->

            <br />

            <div class="topic"> 
            <div class="Previous"><a class="topic" href="HTMLIntroduction.aspx">« Previous Chapter</a></div> 
            <div class="movenext"><a class="topic" href="HTMLAttributes.aspx">Next Chapter » </a></div>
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