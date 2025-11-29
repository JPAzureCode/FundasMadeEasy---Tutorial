<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HTMLLayouts.aspx.cs" Inherits="Funda_HTML_HTMLLayouts" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Layouts </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />


</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;">

<form id="form1" runat="server">

<div id="top">
	<%
        //Top Banner Image     
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLLayouts.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLLayouts.aspx"));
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
            <div class="Previous"><a class="topic" href="HTMLForms.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLFundaColors.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <div class="runtext15">
    
            <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Layouts </span></h2>

            <br />

            HTML Layouts are widely used by almost all websites to give their webages a uniform and organized way.
            All the webaites have been designed to look like as magazine or newspaper. This is done by using the &lt;table&gt; tag or
            &lt;div&gt; tag. Also, the CSS which plays a main role in positioning the HTML elememts and 
            to define different color of the HTML elememts.
            <br /><br />

            <h2 class="subheading">HTML Example using the &lt;div&gt; Tag</h2><br />

            Here &lt;div&gt; tag is used to position the HTML elements and CSS used gives background color to the HTML elements. Shown
            below is an example of Layout using &lt;div&gt; tag.
            <br /><br />

            <b>HTML Example for Layout</b>
            <br />

            <div id="divLayout" runat="server"></div>            
            <br />

            To edit the above code and see the result <br /><br />
                <asp:Button ID="btnEditHTMLSource" runat="server" Text="Edit Layout HTML" 
                    onclick="btnEditHTMLSource_Click" />

                <br /><br />
 
            <b>For the Layout code shown above, HTML result is as shown below.</b>
            <br /><br />

            <%--<div id="divHTMLLayoutRender" runat="server"></div>--%>
            <iframe  id="Iframe1" width="650" height="350" frameborder="0" ></iframe>
            
            <br />

            <h2 class="subheading">HTML Example using the &lt;table&gt; Tag</h2><br />

            Here &lt;table&gt; tag is used to position the HTML elements and CSS used gives background color to the HTML elements. Shown
            below is an example of Layout using &lt;div&gt; tag.
            <br /><br />

            <b>HTML Example for Layout</b>

            <br />

            <div id="divTableLayout" runat="server"></div>
            
            <br />

            To edit the above code and see the result <br /><br />
                <asp:Button ID="btnEditTableLayout" runat="server" Text="Edit Layout HTML" 
                    onclick="btnEditTableLayout_Click" />

                <br /><br />
 
            <b>For the Layout code shown above, HTML result is as shown below.</b>
            <br /><br />

            <%--<div id="divHTMLLayoutRender" runat="server"></div>--%>
            <iframe  id="Iframe2" width="650" height="385" frameborder="0" ></iframe>
            
            <br /><br />

            Note: The CSS used in the Layouts can be moved to an external file and can be used as a single 
                    style sheet for all the webpages in the website. By doing this it helps to easily maintain and change the 
                    CSS code.

            <br /><br /> 

           <%-- To Know about more HTML Tags reffer to <a href="#">Tags List</a>.<br /><br />--%>

            </div>  <!-- closing runtext15 -->

            <script language="javascript" type="text/javascript">

                document.getElementById('Iframe1').src = 'LayoutDefaultHTML.html';

                document.getElementById('Iframe2').src = 'LayoutDefaultTableHTML.html';

            </script>

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLForms.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLFundaColors.aspx">Next Chapter »</a></div>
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
