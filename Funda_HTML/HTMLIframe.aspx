<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLIframe.aspx.cs" Inherits="Funda_HTML_HTMLIframe" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Iframe </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript" type="text/javascript">

        function RefreshParent() {

            document.getElementById('HTMLIframe').src = 'HTMLIframeExample1.html';
            document.getElementById('Iframe1').src = 'HTMLIframeExample2.html';
        }

        function RefreshParent1(Path) {

            document.getElementById('HTMLIframe').src = Path;
            document.getElementById('Iframe1').src = 'HTMLIframeExample2.html';
        }

        function RefreshParent2(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLIframeExample1.html';
            document.getElementById('Iframe1').src = Path;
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLIframe.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLIframe.aspx"));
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
            <div class="Previous"><a class="topic" href="HTMLLists.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLForms.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Iframe </span></h2>

            <br />
            <div class="runtext15">
    

            How to show a webpage inside an webpage, that is done by using &lt;iframe&gt; tag.
            <br /><br />
            
            <b>HTML Example for &lt;iframe&gt; Tag</b>
            <br /><br />
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlIframeSample" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>
            
            <br />
            <asp:Button ID="btnHtmlIframeSample" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnHtmlIframeSample_Click" />
             
            <br /><br />

            Note: 
            In the example shown above the attributes "width" and "height" can be changed to make the Iframe Small or Big.
              
            <br /><br />

            <h2 class="subheading">HTML "target" attribute of &lt;a&gt; tag, using Iframe</h2><br />

            Iframe can be used as the target for the &lt;a&gt; tag. 
            In the &lt;a&gt; tag the "target" attribute has to refer name attribute of the Iframe.<br /><br />
            
            <b>HTML Example for &lt;iframe&gt; Tag using the "target" attribute of &lt;a&gt; tag</b>
            <br /><br />
 
             <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlIframeTarget" TextMode="MultiLine" class="biginput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe1" class="bigoutput"  ></iframe> </td>
                </tr>
            </table>
            
            <br />
            <asp:Button ID="btnHtmlIframeTarget" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnHtmlIframeTarget_Click" />
             
            <br /><br />
            <br />

            <%--To Know about more HTML Tags reffer to <a href="#">Tags List</a>.<br /><br />--%>

            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLLists.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLForms.aspx">Next Chapter »</a></div>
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
