<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLJavascript.aspx.cs" Inherits="Funda_HTML_HTMLJavascript" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Javascript </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript">

        function RefreshParent() {

            document.getElementById('HTMLIframe').src = 'HTMLJavascriptExample1.html'; 
            document.getElementById('Iframe1').src = 'HTMLJavascriptExample2.html';
            document.getElementById('Iframe2').src = 'HTMLJavascriptExample3.html';
        }

        function RefreshParent1(Path) {

            document.getElementById('HTMLIframe').src = Path;
            document.getElementById('Iframe1').src = 'HTMLJavascriptExample2.html';
            document.getElementById('Iframe2').src = 'HTMLJavascriptExample3.html';
        }

        function RefreshParent2(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLJavascriptExample1.html';
            document.getElementById('Iframe1').src = Path;
            document.getElementById('Iframe2').src = 'HTMLJavascriptExample3.html';
        }

        function RefreshParent3(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLJavascriptExample1.html';
            document.getElementById('Iframe1').src = 'HTMLJavascriptExample2.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLJavascript.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLJavascript.aspx"));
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
		
            <%--<h1 class="mainheading">Learn HTML <span class="style_h1"> - Attributes </span></h1><br />--%>            

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLFundaColorNames.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLEntities.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <div class="runtext15">
    
            <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Javascript </span></h2>

            <br />

            Javascript is a client side script used widely by web developers to manipulate Images and dynamically change in HTML.<br /><br />

            Javascript can be embedded on the same web page or maintained as an external file. If it is an external file then it can be used for
            many webpages, making maintenance/change easy.

            <br /><br />

            <b>HTML Javascript Example </b>
            
            <br />
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlJavascript" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>
                
            <br />

            <asp:Button ID="btnHtmlJavascript" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnHtmlJavascript_Click" />
                                 
            <br /><br />
              
            <h2 class="subheading">HTML Javascript Events</h2><br />

            We can use Javascript Events in many ways. Shown below is an simple example of events.
            <br /><br />
            
            <b>HTML Javascript Example </b>            
            <br /><br />
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtJavascriptEvent" TextMode="MultiLine" class="vbiginput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe1" class="vbigoutput"  ></iframe> </td>
                </tr>
            </table>
                
            <br />

            <asp:Button ID="btnHTMLJavascriptEvent" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnHTMLJavascriptEvent_Click" />
                                 
            <br /><br />

            Note: The event is triggered from the HTML Button. It calls the Javascript Program on clicking the button.

            <br /><br />

            <h2 class="subheading">HTML &lt;noscript&gt; Tag</h2><br />

            We &lt;noscript&gt; Tag can be used to identify the browsers that do not support Javascript or have disabled the Javascript in their browsers.
            <br /><br />

            &lt;noscript&gt; Tag contents only be visible if the javascript can not be used by the browser, else it will be ignored.
             
            <br /><br />
            
            <b>HTML Javascript Example </b>
            <br /><br />
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHTMLJavaScriptNoScript" TextMode="MultiLine" class="biginput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe2" class="bigoutput"  ></iframe> </td>
                </tr>
            </table>
                
            <br />

            <asp:Button ID="btnHTMLJavaScriptNoScript" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnHTMLJavaScriptNoScript_Click" />
                                 
            <br /><br />

            <h2 class="subheading">Javascript in External File</h2><br />

            If you are using a javascript that is common across web pages then you can use an external file linkup using
            &lt;script&gt; Tag. The example is as shown below.

            <br /><br />

            Example:<br />
                <div class="codehighlight"> &lt;script src="Externalfile.js" type="text/javascript" /&gt;  </div>
             

            Note: The src attribute is used to mention the external file name that has the javascript. 

            <br /><br />
            <br />
            <%--To Know about more HTML Tags reffer to <a href="#">Tags List</a>.<br /><br />--%>

            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLFundaColorNames.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLEntities.aspx">Next Chapter »</a></div>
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
