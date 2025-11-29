<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLFonts.aspx.cs" Inherits="HTML_HTMLFonts" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Fonts </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript" type="text/javascript">

        function RefreshParent() {

            document.getElementById('HTMLIframe').src = 'HTMLFontsExample1.html';
            document.getElementById('Iframe1').src = 'HTMLFontsExample2.html';
            document.getElementById('Iframe2').src = 'HTMLFontsExample3.html';
        }

        function RefreshParent1(Path) {

            document.getElementById('HTMLIframe').src = Path;
            document.getElementById('Iframe1').src = 'HTMLFontsExample2.html';
            document.getElementById('Iframe2').src = 'HTMLFontsExample3.html';
        }

        function RefreshParent2(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLFontsExample1.html';
            document.getElementById('Iframe1').src = Path;
            document.getElementById('Iframe2').src = 'HTMLFontsExample3.html';
        }

        function RefreshParent3(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLFontsExample1.html';
            document.getElementById('Iframe1').src = 'HTMLFontsExample2.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLFonts.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLFonts.aspx"));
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

            <%--<h1 class="mainheading">Learn HTML <span class="style_h1"> - HTML Fonts </span></h1><br />--%>

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLComment.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLHeadTag.aspx">Next Chapter »</a></div>
            </div>

            <br />

            <div class="runtext15">

                <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Fonts </span></h2>

                <br />

                &lt;font&gt; tag is used to set the face, size and color to the text in your webpage.<br /><br />

                There are three main attributes to &lt;font&gt; tag face, size and color, using these lot of effects needed on the webpage can be achieved.<br /><br />

                <span style="color:Red;font-weight:bold">
                Note: </span>The &lt;font&gt; tag is depricated in HTML 4.01 and not supported in HTML 5. Need to use CSS style to manipulate the font.
                
                <br /><br />

            <b>HTML Example for &lt;font&gt; Tag attribute size</b><br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlFontSize" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>
            
            <br />
            <asp:Button ID="btnHtmlFontSize" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnHtmlFontSize_Click" />            
            <br /><br />

            Note: The &lt;font&gt; tag size can be specified from 1 to 7, where 1 is the smallest size and 7 is the largest size. 
            <br /><br />

            <b>HTML Example for &lt;font&gt; Tag attribute face</b><br />
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlFontFace" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe1" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>
            
            <br />
            <asp:Button ID="btnHtmlFontFace" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnHtmlFontFace_Click" />            
            <br /><br />

            <b>HTML Example for &lt;font&gt; Tag attribute color</b><br />
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlFontColor" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe2" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>
            
            <br />
            <asp:Button ID="btnHtmlFontColor" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnHtmlFontColor_Click" />            
            <br /><br />           
            <br />
               
            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLComment.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLHeadTag.aspx">Next Chapter » </a></div>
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
