<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLImages.aspx.cs" Inherits="HTML_HTMLImages" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Images  </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript">

        function RefreshParent() {

            document.getElementById('HTMLIframe').src = 'HTMLImagesExample1.html';
            document.getElementById('Iframe1').src = 'HTMLImagesExample2.html';
        }

        function RefreshParent1(Path) {

            document.getElementById('HTMLIframe').src = Path;
            document.getElementById('Iframe1').src = 'HTMLImagesExample2.html';
        }

        function RefreshParent2(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLImagesExample1.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLImages.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLImages.aspx"));
                objHTMLFUndasMenu = null;
            %>
		</div>  <!-- Closing div leftTutLinks -->

		<div id="main">			
            <%--<h1 class="mainheading">Learn HTML <span class="style_h1"> - HTML Images </span></h1><br />--%>

		    <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		    %>

            <div style="clear:both;"></div>

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLFormatting.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLComment.aspx">Next Chapter »</a></div>
            </div>

            <br />

            <div class="runtext15">

                <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Images </span></h2>

                <p> Image Tag is used to display image in a webpage. You can see an example of Image Tag below. </p> 

                <table border="0" width="100%">
                    <tr>
                        <td width="50%" class="leftheader"><b>Source:</b></td>
                        <td width="50%" class="leftheader"><b>Result:</b></td>
                    </tr>
                    <tr>
                        <td><asp:TextBox runat="server" ID="txtImageHtml" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                        <td><iframe  id="HTMLIframe" class="smalloutput"  ></iframe> </td>
                    </tr>
                </table>
                
                <br />
                <asp:Button ID="btnImageSubmit" runat="server" CssClass="leftheader" Text="Execute HTML" 
                    onclick="btnImageSubmit_Click" />
                
                <%--In the &lt;img&gt; Tag example shown above, the src is the main attribute used to provide the filename of the image to be displayed.
                The width and height attribute are used to specify the width and height of the Image in pixels or percentage. 
                Only src is mandatory attribute, the width and height attribute are not mandatory image will be displayed even with out them.--%>
        
                <br /><br />
                Note: 
                <ul type="square">
                    <li>In the &lt;img&gt; Tag the src is the main attribute used to provide the filename of the image to be displayed.</li>
                    <li>In the &lt;img&gt; Tag the src is mandatory attribute. Image will be displayed even with out the width and height attribute.</li>
                    <li>In the example shown above one of the &lt;img&gt; Tag have width and height attribute in percentage.
                        You can see it is reduced to 25% of the original size.</li>
                    <li>In the &lt;img&gt; Tag the border attribute is assigned a value of "1" to put a border around Images.</li>
                    <li>There is usage of &lt;hr&gt; Tag that is used to put an horizontal line in betweeen the two &lt;img&gt; Tag.</li>
                </ul>

                <h2 class="subheading">HTML Image Align Attribute</h2><br />

                The align attribute when used with the &lt;img&gt; Tag it shows the image in the left or right according
                to the usage.<br />

                <table border="0" width="100%">
                    <tr>
                        <td width="50%" class="leftheader"><b>Source:</b></td>
                        <td width="50%" class="leftheader"><b>Result:</b></td>
                    </tr>
                    <tr>
                        <td><asp:TextBox runat="server" ID="txtImageAlign" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                        <td><iframe  id="Iframe1" class="smalloutput"  ></iframe> </td>
                    </tr>
                </table>
                
                <br />
                <asp:Button ID="btnImageAlign" runat="server" CssClass="leftheader" Text="Execute HTML" 
                    onclick="btnImageAlign_Click" />

                <br /><br />
                Note: 
                <ul type="square">
                    <li>In the &lt;img&gt; Tag the align attribute is used to align the image to left or right as specified.</li>
                    <li>In the &lt;img&gt; Tag the &lt;br&gt; Tag is being used to provide new lines in between the image.</li>                    
                </ul>

                <br />

                <h2 class="subheading">HTML Img Tag Width and Height </h2><br>

                In the &lt;img&gt; Tag the width and height needs to be specified that will show the size of space it would occupy in the webpage. 
                By doing this you can fix the size of the image and your webpage will look the same even if you change the Image shown by the &lt;img&gt; Tag.<br /><br />
                    
                Example:<br />
                <div class="codehighlight">  &lt;img src="FundaLogo.jpg" width="182" height="112"&gt; </div><br />


                <h2 class="subheading">HTML Img Tag Alt Attribute </h2><br>

                The &lt;img&gt; Tag Alt attribute, if used will show as alternate text when the image does not load in the webpage.<br /><br />

                The Image not being shown may be for many reasons like slow internet connection or the filename of the image has been changed.<br /><br /> 
                
                Example:<br />
                <div class="codehighlight">  &lt;img src="FundaLogo.jpg" alt="Funda Logo"&gt; </div>

                <br /><br />

                <%--Reffer to the <a href="#">&lt;img&gt; Tag</a> to see a detailed list of all the attributes that can be used with &lt;img&gt; Tag,
                 to get different effects on the webpage.

                <br /><br />--%>

            </div>  <!-- closing runtext15 -->

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLFormatting.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLComment.aspx">Next Chapter »</a></div>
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
