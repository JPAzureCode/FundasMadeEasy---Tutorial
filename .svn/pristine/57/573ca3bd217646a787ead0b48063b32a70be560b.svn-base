<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLHeadTag.aspx.cs" Inherits="Funda_HTML_HTMLHeadTag" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Head Tag </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript" type="text/javascript">

        function RefreshParent() {

            document.getElementById('HTMLIframe').src = 'HTMLHeadTagExample1.html';
            document.getElementById('Iframe1').src = 'HTMLHeadTagExample2.html';
            document.getElementById('Iframe2').src = 'HTMLHeadTagExample3.html';
        }

        function RefreshParent1(Path) {

            document.getElementById('HTMLIframe').src = Path;
            document.getElementById('Iframe1').src = 'HTMLHeadTagExample2.html';
            document.getElementById('Iframe2').src = 'HTMLHeadTagExample3.html';
        }

        function RefreshParent2(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLHeadTagExample1.html';
            document.getElementById('Iframe1').src = Path;
            document.getElementById('Iframe2').src = 'HTMLHeadTagExample3.html';
        }

        function RefreshParent3(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLHeadTagExample1.html';
            document.getElementById('Iframe1').src = 'HTMLHeadTagExample2.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLHeadTag.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLHeadTag.aspx"));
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
            <div class="Previous"><a class="topic" href="HTMLFonts.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLCSSTag.aspx">Next Chapter »</a></div>
            </div>

            <br />

            <div class="runtext15">
                <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Head </span></h2>

                <br />
    
            The &lt;head &gt; tag is the first tag inside the &lt;html &gt; tag. This &lt;head &gt; tag contains many other tag, those tags
            are &lt;title&gt;, &lt;style&gt;, &lt;meta&gt;, &lt;script&gt;, &lt;link&gt; and &lt;base &gt;.
            <br /><br />

                          
            <h2 class="subheading">HTML &lt;title&gt; tag</h2><br />

            Every webpage contains the &lt;title&gt; tag as part of the &lt;head &gt; tag. It is used in the ways listed below.
            
            <ul type="square">
                <li>Shows the title text in the top of the browser</li>
                <li>When added as favourite the title text is used</li>
                <li>It is used by the Search Engines to index the webpages </li>
            </ul>           

            If you want your webages showing a meaningful title write a proper one. A meaningful title will make your page indexed by the search engine 
            and will be available in the Google/ Yahoo/ Bling search result.
            <br /><br />
            
            Example:<br />
            <div class="codehighlight">
                &lt;!DOCTYPE html&gt;<br />
                &lt;html&gt;<br />
                &lt;head&gt;<br />
                &lt;title>Title goes here...&lt;/title&gt;<br />
                &lt;/head&gt;<br /><br />

                &lt;body&gt;<br />
                The webpage content here......<br />
                &lt;/body&gt;<br /><br />

                &lt;/html&gt;<br />
            </div>            

            <br />

            <h2 class="subheading">HTML &lt;base&gt; tag</h2><br />

            &lt;base&gt; tag provides the base URL for all the relative URL of the webpage. 

            <br /><br />

            <b>HTML Example for &lt;base&gt; Tag</b>
            
                <br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlBaseTag" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>
            
            <br />
            <asp:Button ID="btnHtmlBaseTag" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnHtmlBaseTag_Click" />
             
            <br /><br /> 

            <h2 class="subheading">HTML &lt;style&gt; tag</h2><br />

            &lt;style&gt; tag is used to apply CSS style with in the webpage. 

            <br /><br />

            <b>HTML Example for &lt;style&gt; Tag</b>
            
                <br />
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlStyle" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe1" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnHtmlStyle" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnHtmlStyle_Click" />
             
            <br /><br />             
            
            <h2 class="subheading">HTML &lt;link&gt; tag</h2><br />

            &lt;link&gt; tag is used to link to an external resourse and the webpage.<br />
             &lt;link&gt; tag is used to link to an sytle sheets. 

            <br /><br />

            Example:<br />
            <div class="codehighlight">
            &lt;head&gt;
            &nbsp;&nbsp;&nbsp;&nbsp;&lt;link rel="stylesheet" type="text/css" href="newstyle.css"&gt;
            &lt;/head&gt;            
            </div>

            <br />   
            
            <h2 class="subheading">HTML &lt;script&gt; tag</h2><br />

            &lt;script&gt; tag is used to write scripts like Javascript.
              
            <br /><br />

            <b>HTML Example for &lt;script&gt; Tag</b>
            
            <br />
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlScript" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe2" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnHtmlScript" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnHtmlScript_Click" />
             
            <br /><br /> 
            
            <h2 class="subheading">HTML &lt;meta&gt; tag</h2><br />

            &lt;meta&gt; tag is used to write data about the webpage and it will not be visible on the webpage.
            The data iin the &lt;meta&gt; tag is provided in Name/Value pair, details about author, keywords, description, revision etc can be provided.
            <br /><br />

            &lt;meta&gt; tag is used by the search engines to pick the relevant information during the search by users. The keywords provided in the 
            &lt;meta&gt; tag makes the webpage searchable by the search engine. Hence the webpage will be listed in the search result in the top
            ranking it better than the webapages with out keywords.
            <br /><br />

            <h2 class="subheading">HTML &lt;meta&gt; tag Examples</h2><br />

            Usage of keywords for search engines:
            <div class="codehighlight">
            &lt;meta name="keywords" content="HTML, CSS, SQL, Interactive SQL, Online Tutorial" /&gt;
            </div><br />
            
            Usage of description of your web page:
            <div class="codehighlight">
            &lt;meta name="description" content="Web tutorials on HTML and SQL" /&gt;
            </div><br />
            
            Usage of the author of a web page:
            <div class="codehighlight">
            &lt;meta name="author" content="David" /&gt;
            </div><br />
            
            Usage of the Refresh document every 30 seconds:
            <div class="codehighlight">
            &lt;meta http-equiv="refresh" content="30" /&gt;
            </div><br />

            Usage of the Page Redirection after 10 seconds:
            <div class="codehighlight">
            &lt;meta http-equiv="refresh" content="10; url=http://www.FundasMadeEasy.com" /&gt;
            </div>
             
            <br /><br /> 

            <%--To Know about more HTML Tags reffer to <a href="#">Tags List</a>.
            <br /><br />--%>
             
            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLFonts.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLCSSTag.aspx">Next Chapter »</a></div>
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
