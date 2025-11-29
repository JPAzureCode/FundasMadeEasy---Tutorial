<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLFormatting.aspx.cs" Inherits="HTML_HTMLFormatting" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Formatting </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

      <script language="javascript">

        function RefreshParent() {

            document.getElementById('HTMLIframe').src = 'HTMLFormattingExample1.html';
            document.getElementById('Iframe1').src = 'HTMLFormattingExample2.html';
            document.getElementById('Iframe2').src = 'HTMLFormattingExample3.html';
        }

        function RefreshParent1(Path) {

            document.getElementById('HTMLIframe').src = Path;
            document.getElementById('Iframe1').src = 'HTMLFormattingExample2.html';
            document.getElementById('Iframe2').src = 'HTMLFormattingExample3.html';
        }

        function RefreshParent2(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLFormattingExample1.html'; 
            document.getElementById('Iframe1').src = Path;
            document.getElementById('Iframe2').src = 'HTMLFormattingExample3.html';
        }

        function RefreshParent3(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLFormattingExample1.html';
            document.getElementById('Iframe1').src = 'HTMLFormattingExample2.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLFormatting.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLFormatting.aspx"));
                objHTMLFUndasMenu = null;
            %>
		</div>  <!-- Closing div leftTutLinks -->

		<div id="main">			
            <%--<h1 class="mainheading">Learn HTML <span class="style_h1"> - HTML Formatting </span></h1><br />--%>

		    <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		    %>

            <div style="clear:both;"></div>
            
            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLAttributes.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLImages.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <div class="runtext15">

             <h2 class="subheading"> HTML Tutorial - <span class="style_h1">HTML Formatting </span> </h2>

           <p>In HTML to produce an webpage with text content is easy, but there are many formatting Tags that you should know, to make 
            it appealing. Here you will find many Tags that are used to format a webpage.            
            </p>

            <b>Formating Example</b>

            <br /><br />

            The HTML shown in the example below tells how we can do some simple formating like Italic, Bold, Center etc. <br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtFormatHtmlCode" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>
                        
            <br />
            <asp:Button ID="btnFormatSubmit" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnFormatSubmit_Click" />

            <br /><br />

            <h2 class="subheading"> HTML Headings </h2><br />

            The Tags &lt;h1&gt; to &lt;h6&gt; are used for making heading. You can use these 6 tags based on the text size required.
            Internet Browsers usually add an empty line after each heading. 

            <br />
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHeadingFormat" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe1" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>

             <br />
            <asp:Button ID="btnHeadingSubmit" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnHeadingSubmit_Click" />

            <br /><br />

            <h2 class="subheading"> HTML Paragraph </h2><br />

            For creating paragraph in HTML document use the &lt;/p&gt; tag. <br /><br />

            In the example shown below, you can see the way attributes are used to give different effect.<br /> The &lt;br&gt; Tag
            shows how we can break a line.

            <br />
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtParagraphFormat" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe2" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnParagraphSubmit" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnParagraphSubmit_Click" />

            <br /><br />

            
            <%--Shown Below is list of HTML Formatting Tags. <br /><br />

            <table border="1" cellpadding="5" style="border-collapse:collapse;" >
		        <tr class="tableheader">
			        <td><div class="tablerows">Tag</div></td>
			        <td><div class="tablerows">Description</div></td>
		        </tr>
		        <tr>
			        <td align="left"><div class="tablerows"><a href="#">&lt;b&gt;</a></div></td>
			        <td align="left"><div class="tablerows">Reffer to http://w3schools.com/html/html_formatting.asp </div></td>
		        </tr>
                <tr>
			        <td align="left"><div class="tablerows"><a href="#">&lt;i&gt;</a></div></td>
			        <td align="left"><div class="tablerows"></div></td>
		        </tr>
		        <tr>
			        <td align="left"><div class="tablerows"><a href="#">&lt;em&gt;</a></div></td>
			        <td align="left"><div class="tablerows"></div></td>
		        </tr>
                <tr>
			        <td align="left"><div class="tablerows"><a href="#">&lt;strong&gt;</a></div></td>
			        <td align="left"><div class="tablerows"></div></td>
		        </tr>
                <tr>
			        <td align="left"><div class="tablerows"><a href="#">&lt;sub&gt;</a></div></td>
			        <td align="left"><div class="tablerows"></div></td>
		        </tr>
                <tr>
			        <td align="left"><div class="tablerows"><a href="#">&lt;sup&gt;</a></div></td>
			        <td align="left"><div class="tablerows"></div></td>
		        </tr>
                <tr>
			        <td align="left"><div class="tablerows"><a href="#">&lt;ins&gt;</a></div></td>
			        <td align="left"><div class="tablerows"></div></td>
		        </tr>
                <tr>
			        <td align="left"><div class="tablerows"><a href="#">&lt;del&gt;</a></div></td>
			        <td align="left"><div class="tablerows"></div></td>
		        </tr>
                <tr>
			        <td align="left"><div class="tablerows"><a href="#">&lt;mark&gt;</a></div></td>
			        <td align="left"><div class="tablerows"></div></td>
		        </tr>
                <tr>
			        <td align="left"><div class="tablerows"><a href="#">&lt;strike&gt;</a></div></td>
			        <td align="left"><div class="tablerows"></div></td>
		        </tr>
                <tr>
			        <td align="left"><div class="tablerows"><a href="#">&lt;code&gt;</a></div></td>
			        <td align="left"><div class="tablerows"></div></td>
		        </tr>
                <tr>
			        <td align="left"><div class="tablerows"><a href="#">&lt;pre&gt;</a></div></td>
			        <td align="left"><div class="tablerows"></div></td>
		        </tr>

            </table>

            <br /><br />--%>


           <%-- To Know about more HTML Tags reffer to <a href="#">Tags List</a>.
            <br /><br />--%>

            </div>  <!-- closing runtext15 -->

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLAttributes.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLImages.aspx">Next Chapter »</a></div>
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
