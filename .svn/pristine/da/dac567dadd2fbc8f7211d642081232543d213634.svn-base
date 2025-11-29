<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HTMLAttributes.aspx.cs" Inherits="HTML_HTMLAttributes" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Attributes </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript">

            function RefreshParent(Path) {

                if (Path != '')
                    document.getElementById('HTMLIframe').src = Path;
                else
                    document.getElementById('HTMLIframe').src = 'HTMLAttributeExample1.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLAttributes.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLAttributes.aspx"));
                objHTMLFUndasMenu = null;
            %>
		</div>  <!-- Closing div leftTutLinks -->

		<div id="main">			
            <%--<h1 class="mainheading">Learn HTML <span class="style_h1"> - Attributes </span></h1><br />--%>
                        
            <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		    %>

            <div style="clear:both;"></div>

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLBasics.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLFormatting.aspx">Next Chapter »</a></div>
            </div>

            <br />
                        
            <div class="runtext15">

            <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Attributes </span> </h2>
            <br />

            Attribute is very important part of HTML. These Attributes are part of many HTML Tags, used to provide differnt effects on the text content of the webpage.
            Attributes are part of the opening Tag always. It is usually in name and value pair like name = "value".
            <br /><br />

            <b>HTML Example for Font</b>
            
                <br />
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtFontHtmlCode" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>            
            
            <br />
            <asp:Button ID="btnImagesSubmit" runat="server" CssClass="leftheader" Text="Execute HTML"  
                onclick="btnSubmit_Click" />
             
            <br /><br />
              
            <%--&lt;font face="arial" color="Blue"&gt;
            <br /><br />--%>

            We have used font tag in the example shown above. <br />
            There are two attributes with name "face" and "color".<br />
            The "face" attribute is used to set the font face, here it is "arial".<br />
            The "color" attribute is used to set the font color to the text content, here it is "blue" and "green".
            
            <br /><br />

            Note: The attributes name and value must be in lowercase. <br />
            World Wide Web Consortium (W3C) recommends lowercase attributes in their HTML 4 recommendation.

            <br /><br />

            <h2 class="subheading">HTML Attribute Reference</h2>

            <br />

            Shown Below is list of HTML Attributes that can be used in nearly all the HTML Tags. <br /><br />

            <table border="1" cellpadding="5" style="border-collapse:collapse;" >
		        <tr class="tableheader">
			        <td><div class="tablerows">Attribute</div></td>
			        <td><div class="tablerows">Description</div></td>
		        </tr>
		        <tr>
			        <td align="left"><div class="tablerows">id</div></td>
			        <td align="left"><div class="tablerows">Using this attribute we can uniquely identify any Tag.</div></td>
		        </tr>
                <tr>
			        <td align="left"><div class="tablerows">title</div></td>
			        <td align="left"><div class="tablerows">Using this we can provide an tooltip text for any Tag.</div></td>
		        </tr>
		        <tr>
			        <td align="left"><div class="tablerows">class</div></td>
			        <td align="left"><div class="tablerows">Used to reffer to class names available in style sheet. Will learn more about style sheet in CSS Tutorial.</div></td>
		        </tr>
                <tr>
			        <td align="left"><div class="tablerows">style</div></td>
			        <td align="left"><div class="tablerows">Used to put CSS style for Tags.</div></td>
		        </tr>

            </table>

            <br /><br />

            <%--More attributes for the HTML Tags, reffer to <a href="#">Attributes List</a>.<br /><br />--%>

            <%--To Know about more HTML Tags reffer to <a href="#">Tags List</a>.<br /><br />--%>

            </div>  <!-- closing runtext15 -->

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLBasics.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLFormatting.aspx">Next Chapter »</a></div>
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
