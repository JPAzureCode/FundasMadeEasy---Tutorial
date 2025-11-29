<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLComment.aspx.cs" Inherits="Funda_HTML_HTMLComment" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Comments </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript" type="text/javascript">

        function RefreshParent(Path) {

            if (Path != '')
                document.getElementById('HTMLIframe').src = Path;
            else
                document.getElementById('HTMLIframe').src = 'HTMLCommentExample1.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLComment.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLComment.aspx"));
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
            <div class="Previous"><a class="topic" href="HTMLImages.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLFonts.aspx">Next Chapter »</a></div>
            </div>

            <br />

            <div class="runtext15">
    
            <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Comments </span></h2>

            <br />

            The Comment Tag if used in the HTML code the internet browser will ignore and will not showup in the webpage. It will be a good practice to comment your
            HTML code to give better understanding of the HTML Code. Also, can comment HTML code if you need for later use.
            <br /><br />

            <b>HTML Example for Comment Tag</b>
            
                <br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlComment" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnHtmlComment" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnHtmlComment_Click" />
             
            <br /><br />
              
            <h2 class="subheading">HTML Multiline Comments</h2><br />

            If you need to comment many line of text in HTML code, use &lt;!-- and --&gt; at the beginning and the ending of the text
            needed to be commented.<br /><br />
            
            Example:<br />
            <div class="codehighlight">
            &lt;!-- This is an example for multiline comments and <br />can be used to comment as many lines needed --&gt;
            </div>            

            <br /><br />

            <%--To Know about more HTML Tags reffer to <a href="#">Tags List</a>.
            <br /><br />--%>

            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLImages.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLFonts.aspx">Next Chapter »</a></div>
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
