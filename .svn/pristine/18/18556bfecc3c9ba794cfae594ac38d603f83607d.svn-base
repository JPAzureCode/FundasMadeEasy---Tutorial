<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLAnchorTag.aspx.cs" Inherits="Funda_HTML_HTMLAnchorTag" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Anchor Tag </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript" type="text/javascript">

        function RefreshParent() {

            document.getElementById('HTMLIframe').src = 'HTMLAnchorTagExample1.html';
            document.getElementById('Iframe1').src = 'HTMLAnchorTagExample2.html';
        }

        function RefreshParent1(Path) {

            document.getElementById('HTMLIframe').src = Path;
            document.getElementById('Iframe1').src = 'HTMLAnchorTagExample2.html';
        }

        function RefreshParent2(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLAnchorTagExample1.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLAnchorTag.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLAnchorTag.aspx"));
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
            <div class="Previous"><a class="topic" href="HTMLCSSTag.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLTableTag.aspx">Next Chapter »</a></div>
            </div>  
            
            <br />                     

            <div class="runtext15">

            <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Text Link </span></h2>

            <br />
    
            In a website there are many webpages that are linked to each other to make it work. These links in between pages are 
            done using the &lt;a&gt; tag, that is called as hyperlink.
            <br /><br />

            The &lt;a&gt; tag can be used to link other websites. Also, can be used as links that download files.
            <br /><br />

            The &lt;a&gt; tag is called as Anchor Tags. Shown below are the examples of &lt;a&gt; tag usage.
            <br /><br />

            <b>HTML &lt;a&gt; Tag Example:</b>
            <br /><br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlAnchorTag" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>
            
            <br />
            <asp:Button ID="btnHtmlAnchorTag" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnHtmlAnchorTag_Click" />
             
            <br /><br />

            The &lt;a&gt; tag using different values for target attribute:<br />
            <ul type="square">
                <li>"_blank" is used to load the webpage in new window</li>
                <li>"_self" is used to load the webpage in the current frame</li>
                <li> "_top" or "_parent"  is used to load the webpage in the same window</li>
            </ul> 
              
            <b>HTML &lt;a&gt; Tag with different Load options, Example:</b>
            
            <br />
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlAnchorTagLoad" TextMode="MultiLine" class="biginput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe1" class="bigoutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnHtmlAnchorTagLoad" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnHtmlAnchorTagLoad_Click" />
             
            <br /><br />
            <h2 class="subheading">HTML Link to portion of the Webpage</h2><br />

            Creating a link, when clicked to show the top portion of the page.<br /><br />
            
            Using the "name" attribute of the &lt;a&gt; Tag to create a link that has to be shown, when clicked at the bottom of the page.
            <br /><br />

            <b>Example:</b>
            <div class="codehighlight">
            &lt;h2&gt;HTML Text &lt;a name="top"&gt; &lt;/a&gt;&lt;/h2&gt;
            </div>
            <br />

            The HTML code below shows how we can create a link, that when clicked will take it to the top portion of the webpage. To
            do that we need to use the keyword "top", mentioned in the "name" attribute.
            <br /><br />

            <b>Example:</b><br />
            <div class="codehighlight">
            &lt;a href="html_links.html#top"&gt;Go to the Top&lt;/a&gt; 
            </div>            

            <br /><br />

            <%--To Know about more HTML Tags reffer to <a href="#">Tags List</a>.<br /><br />--%>

            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLCSSTag.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLTableTag.aspx">Next Chapter »</a></div>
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
