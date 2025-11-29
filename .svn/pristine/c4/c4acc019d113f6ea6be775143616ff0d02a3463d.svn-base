<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HTMLColors.aspx.cs" Inherits="HTML_HTMLColors" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Tutorial - HTML Colors </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLColors.aspx"));        
	%>
	
    <% 
        //Top Bar Immediately after the Top Banner
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
		<!-- Ads -->
		<%
		    //Top Middle Row 3 AD's    
            Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		%>

        <%-- Required piece of html related to Alignment --%>
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                clsHTMLFundasMenu objHTMLFUndasMenu = new clsHTMLFundasMenu();
                
                //Left Menu
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLColors.aspx"));
                objHTMLFUndasMenu = null;
            %>
		</div>  <!-- Closing div leftTutLinks -->

		<div id="main">			
            <h1 class="mainheading">Learn HTML <span class="style_h1"> - HTML Colors </span></h1><br />
            <!-- Error message from other pages -->

            <br />
            <div class="topic">
            <div class="Previous"><a class="topic" href="#">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="#">Next Chapter » Update SQL</a></div>
            </div>

            <h2 class="subheading">HTML Tutorial - HTML Colors </h2>

            <br />
            <div class="runtext15">

        
               
<p>Colors are very important to give a good look and feel to your website. You can specify colors on page level using &lt;body&gt; tag or you can set colors for individual tags.</p>
<p>The &lt;body&gt; tag has following attributes which can be used to set different colors:</p>
<UL>
<LI> <b> bgcolor:</b> Sets a color for the background of the page.
<LI> <b> text:</b> Sets a color for the body text.
<LI> <b> alink:</b> Sets a color for active links or selected links.
<LI> <b> link:</b> Sets a color for linked text.
<LI> <b> vlink:</b> Sets a color for visited links - that is, for linked text that you have already clicked on.
</UL>
<p><b>NOTE:</b> It is recommended to use CSS to set background or text colors.</p>
<p><b>HTML Color Coding Methods:</b></p>
<p>There are following three different methods to set colors in your web page:</p>
<UL>
<LI> <b> Color names:</b> You can specify color names directly like green, blue or red.
<LI> <b> Hex codes:</b> A six-digit code representing the amount of red, green, and blue that make up the color.
<LI> <b> Color decimal or percentage values:</b> This value is specified using the rgb( ) property.
</UL>
<p>Now we will see these coloring schemes one by one.</p>

<p><b>HTML Colors - Color Names:</b></p>
<p>
You can sepecify direct a color name to set text or background color. W3C has listed 16 basic color names that will validate with an HTML validator but there are over 200 different color names
</p>
<p><b>W3C Standard 16 Colors:</b></p>
<p>
Here is the list of W3C Standard 16 Colors names and it is recommended to use them.</p>


<table class="reference" width="100%"> 
<tr height="20">
<td bgcolor="#000000" height="20" width="20">
</td>
<td height="20" width="100">Black
</td>
<td bgcolor="#808080" height="20" width="20">
</td>
<td height="20" width="100">Gray 
</td>
<td bgcolor="#c0c0c0" height="20" width="20">
</td>
<td height="20" width="100">Silver
</td>
<td bgcolor="#ffffff" height="20" width="20">
</td>
<td height="20" width="100">White
</td>
</tr>
<tr height="20">
<td bgcolor="#00ffff" height="20" width="20">
</td>
<td height="20" width="100">Yellow
</td>
<td bgcolor="#00ff00" height="20" width="20">
</td>
<td height="20" width="100">Lime
</td>
<td bgcolor="#00ffff" height="20" width="20">
</td>
<td height="20" width="100">Aqua
</td>
<td bgcolor="#ff00ff" height="20" width="20">
</td>
<td height="20" width="100">Fuchsia
</td>
</tr>
<tr height="20">
<td bgcolor="#ff0000" height="20" width="20">
</td>
<td height="20" width="100">Red
</td>
<td bgcolor="#008000" height="20" width="20">
</td>
<td height="20" width="100">Green
</td>
<td bgcolor="#0000ff" height="20" width="20">
</td>
<td height="20" width="100">Blue
</td>
<td bgcolor="#800080" height="20" width="20">
</td>
<td height="20" width="100">Purple
</td>
</tr>
<tr height="20">
<td bgcolor="#800000" height="20" width="20">
</td>
<td height="20" width="100">Maroon
</td>
<td bgcolor="#808000" height="20" width="20">
</td>
<td height="20" width="100">Olive
</td>
<td bgcolor="#000080" height="20" width="20">
</td>
<td height="20" width="100">Navy
</td>
<td bgcolor="#008080" height="20" width="20">
</td>
<td height="20" width="100">Teal
</td>
</tr>
</table>



<p><b>HTML Colors - Hex Codes:</b></p>
<p>A hexadecimal is a 6 digit representation of a color. The first two digits(RR) represent a red value, the next two are a green value(GG), and the last are the blue value(BB).</p>
<p>A hexadecimal value can be taken from any graphics software like Adobe Photoshop, Jasc Paintshop Pro or even using Advanced Paint Brush.</p>
<p>Each hexadecimal code will be preceded by a pound or hash sign #. Following are the examples to use Hexadecimal notation.</p>

<table class="reference" width="100%"> 
<tr height="20">
<td bgcolor="#c0c0c0" height="20" width="100" align="center"><b>Color</b>
</td>
<td bgcolor="#c0c0c0" height="20" width="100" align="center"><b>Color HEX</b>
</td>
</tr>
<tr height="20">
<td bgcolor="#000000" height="20" width="100">
</td>
<td bgcolor="" height="20" width="100" >#000000
</td>
</tr>
<tr height="20">
<td bgcolor="#FF0000" height="20" width="100">
</td>
<td bgcolor="" height="20" width="100" >#FF0000
</td>
</tr>
<tr height="20">
<td bgcolor="#00FF00" height="20" width="100">
</td>
<td bgcolor="" height="20" width="100" >#00FF00
</td>
</tr>
<tr height="20">
<td bgcolor="#0000FF" height="20" width="100">
</td>
<td bgcolor="" height="20" width="100" >#0000FF
</td>
</tr>
<tr height="20">
<td bgcolor="#FFFF00" height="20" width="100">
</td>
<td bgcolor="" height="20" width="100" >#FFFF00
</td>
</tr>
<tr height="20">
<td bgcolor="#00FFFF" height="20" width="100">
</td>
<td bgcolor="" height="20" width="100" >#00FFFF
</td>
</tr>
<tr height="20">
<td bgcolor="#FF00FF" height="20" width="100">
</td>
<td bgcolor="" height="20" width="100" >#FF00FF
</td>
</tr>
<tr height="20">
<td bgcolor="#C0C0C0" height="20" width="100">
</td>
<td bgcolor="" height="20" width="100" >#C0C0C0
</td>
</tr>
<tr height="20">
<td bgcolor="#FFFFFF" height="20" width="100">
</td>
<td bgcolor="" height="20" width="100" >#FFFFFF
</td>
</tr>
</table>

<p><b>HTML Colors - RGB Values:</b></p>
<p>
This color value is specified using the <b>rgb( )</b> property. This property takes three values, one each for red, green, and blue. The value can be an integer between 0 and 255 or a percentage.
</p>
<p><b>
NOTE:</b> All the browsers does not support rgb() property of color so it is recommended not to use it.</p>
<p>
Following is the example to show few colors using RGB values.
</p>
<table bgcolor="#ffffff" class="reference" width="100%"> 
<tr height="20">
<td bgcolor="#c0c0c0" height="20" width="100" align="center"><b>Color</b>
</td>
<td bgcolor="#c0c0c0" height="20" width="100" align="center"><b>Color HEX</b>
</td>
</tr>
<tr height="20">
<td bgcolor="rgb(0,0,0)" height="20" width="100" align="center">
</td>
<td bgcolor="" height="20" width="100" align="center">rgb(0,0,0)
</td>
</tr>
<tr height="20">
<td bgcolor="rgb(255,0,0)" height="20" width="100" align="center">
</td>
<td bgcolor="" height="20" width="100" align="center">rgb(255,0,0)
</td>
</tr>
<tr height="20">
<td bgcolor="rgb(0,255,0)" height="20" width="100" align="center">
</td>
<td bgcolor="" height="20" width="100" align="center">rgb(0,255,0)
</td>
</tr>
<tr height="20">
<td bgcolor="rgb(0,0,255)" height="20" width="100" align="center">
</td>
<td bgcolor="" height="20" width="100" align="center">rgb(0,0,255)
</td>
</tr>
<tr height="20">
<td bgcolor="rgb(255,255,0)" height="20" width="100" align="center">
</td>
<td bgcolor="" height="20" width="100" align="center">rgb(255,255,0)
</td>
</tr>
<tr height="20">
<td bgcolor="rgb(0,255,255)" height="20" width="100" align="center">
</td>
<td bgcolor="" height="20" width="100" align="center">rgb(0,255,255)
</td>
</tr>
<tr height="20">
<td bgcolor="rgb(255,0,255)" height="20" width="100" align="center">
</td>
<td bgcolor="" height="20" width="100" align="center">rgb(255,0,255)
</td>
</tr>
<tr height="20">
<td bgcolor="rgb(192,192,192)" height="20" width="100" align="center">
</td>
<td bgcolor="" height="20" width="100" align="center">rgb(192,192,192)
</td>
</tr>
<tr height="20">
<td bgcolor="rgb(255,255,255)" height="20" width="100" align="center">
</td>
<td bgcolor="" height="20" width="100" align="center">rgb(255,255,255)
</td>
</tr>
</table>

<p><b>Browser Safe Colors:</b></p>
<p>Here is the list of 216 colors which are supposed to be most safe and computer independent colors. These colors very from hexa code 000000 to FFFFFF. These color are safe to use because they ensure that all computers would display the colors correctly when running a 256 color palette:</p>

<table class="reference" width="100%"> 
<tr height="20">
<td bgcolor="#000000" height="20" width="30" align="center"> <font color="#FFFFFF">000000</font>
</td>
<td bgcolor="#000033" height="20" width="30" align="center"><font color="#FFFFFF">000033</font>
</td>
<td bgcolor="#000066" height="20" width="30" align="center"><font color="#FFFFFF">000066</font>
</td>
<td bgcolor="#000099" height="20" width="30" align="center"><font color="#FFFFFF">000099</font>
</td>
<td bgcolor="#0000CC" height="20" width="30" align="center"><font color="#FFFFFF">0000CC</font>
</td>
<td bgcolor="#0000FF" height="20" width="30" align="center"><font color="#FFFFFF">0000FF</font>
</td>
</tr>

<tr height="20">
<td bgcolor="#003300" height="20" width="30" align="center"> <font color="#FFFFFF">003300</font>
</td>
<td bgcolor="#003333" height="20" width="30" align="center"><font color="#FFFFFF">003333</font>
</td>
<td bgcolor="#003366" height="20" width="30" align="center"><font color="#FFFFFF">003366</font>
</td>
<td bgcolor="#003399" height="20" width="30" align="center"><font color="#FFFFFF">003399</font>
</td>
<td bgcolor="#0033CC" height="20" width="30" align="center"><font color="#FFFFFF">0033CC</font>
</td>
<td bgcolor="#0033FF" height="20" width="30" align="center"><font color="#FFFFFF">0033FF</font>
</td>
</tr>

<tr height="20">
<td bgcolor="#006600" height="20" width="30" align="center"> <font color="#FFFFFF">006600</font>
</td>
<td bgcolor="#006633" height="20" width="30" align="center"><font color="#FFFFFF">006633</font>
</td>
<td bgcolor="#006666" height="20" width="30" align="center"><font color="#FFFFFF">006666</font>
</td>
<td bgcolor="#006699" height="20" width="30" align="center"><font color="#FFFFFF">006699</font>
</td>
<td bgcolor="#0066CC" height="20" width="30" align="center"><font color="#FFFFFF">0066CC</font>
</td>
<td bgcolor="#0066FF" height="20" width="30" align="center"><font color="#FFFFFF">0066FF</font>
</td>
</tr>

<tr height="20">
<td bgcolor="#009900" height="20" width="30" align="center"> <font color="#FFFFFF">009900</font>
</td>
<td bgcolor="#009933" height="20" width="30" align="center"><font color="#FFFFFF">009933</font>
</td>
<td bgcolor="#009966" height="20" width="30" align="center"><font color="#FFFFFF">009966</font>
</td>
<td bgcolor="#009999" height="20" width="30" align="center"><font color="#FFFFFF">009999</font>
</td>
<td bgcolor="#0099CC" height="20" width="30" align="center"><font color="#FFFFFF">0099CC</font>
</td>
<td bgcolor="#0099FF" height="20" width="30" align="center"><font color="#FFFFFF">0099FF</font>
</td>
</tr>

<tr height="20">
<td bgcolor="#00CC00" height="20" width="30" align="center"> <font color="#FFFFFF">00CC00</font>
</td>
<td bgcolor="#00CC33" height="20" width="30" align="center"><font color="#FFFFFF">00CC33</font>
</td>
<td bgcolor="#00CC66" height="20" width="30" align="center"><font color="#FFFFFF">00CC66</font>
</td>
<td bgcolor="#00CC99" height="20" width="30" align="center"><font color="#FFFFFF">00CC99</font>
</td>
<td bgcolor="#00CCCC" height="20" width="30" align="center"><font color="#FFFFFF">00CCCC</font>
</td>
<td bgcolor="#00CCFF" height="20" width="30" align="center"><font color="#FFFFFF">00CCFF</font>
</td>
</tr>

<tr height="20">
<td bgcolor="#00FF00" height="20" width="30" align="center"> <font color="#FFFFFF">00FF00</font>
</td>
<td bgcolor="#00FF33" height="20" width="30" align="center"><font color="#FFFFFF">00FF33</font>
</td>
<td bgcolor="#00FF66" height="20" width="30" align="center"><font color="#FFFFFF">00FF66</font>
</td>
<td bgcolor="#00FF99" height="20" width="30" align="center"><font color="#FFFFFF">00FF99</font>
</td>
<td bgcolor="#00FFCC" height="20" width="30" align="center"><font color="#FFFFFF">00FFCC</font>
</td>
<td bgcolor="#00FFFF" height="20" width="30" align="center"><font color="#FFFFFF">00FFFF</font>
</td>
</tr>

<tr height="20">
<td bgcolor="#330000" height="20" width="30" align="center"> <font color="#FFFFFF">330000</font>
</td>
<td bgcolor="#330033" height="20" width="30" align="center"><font color="#FFFFFF">330033</font>
</td>
<td bgcolor="#330066" height="20" width="30" align="center"><font color="#FFFFFF">330066</font>
</td>
<td bgcolor="#330099" height="20" width="30" align="center"><font color="#FFFFFF">330099</font>
</td>
<td bgcolor="#3300CC" height="20" width="30" align="center"><font color="#FFFFFF">3300CC</font>
</td>
<td bgcolor="#3300FF" height="20" width="30" align="center"><font color="#FFFFFF">3300FF</font>
</td>
</tr>

<tr height="20">
<td bgcolor="#333300" height="20" width="30" align="center"> <font color="#FFFFFF">333300</font>
</td>
<td bgcolor="#333333" height="20" width="30" align="center"><font color="#FFFFFF">333333</font>
</td>
<td bgcolor="#333366" height="20" width="30" align="center"><font color="#FFFFFF">333366</font>
</td>
<td bgcolor="#333399" height="20" width="30" align="center"><font color="#FFFFFF">333399</font>
</td>
<td bgcolor="#3333CC" height="20" width="30" align="center"><font color="#FFFFFF">3333CC</font>
</td>
<td bgcolor="#3333FF" height="20" width="30" align="center"><font color="#FFFFFF">3333FF</font>
</td>
</tr>

<tr height="20">
<td bgcolor="#336600" height="20" width="30" align="center"> <font color="#FFFFFF">336600</font>
</td>
<td bgcolor="#336633" height="20" width="30" align="center"><font color="#FFFFFF">336633</font>
</td>
<td bgcolor="#336666" height="20" width="30" align="center"><font color="#FFFFFF">336666</font>
</td>
<td bgcolor="#336699" height="20" width="30" align="center"><font color="#FFFFFF">336699</font>
</td>
<td bgcolor="#3366CC" height="20" width="30" align="center"><font color="#FFFFFF">3366CC</font>
</td>
<td bgcolor="#3366FF" height="20" width="30" align="center"><font color="#FFFFFF">3366FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#339900" height="20" width="30" align="center"> <font color="#FFFFFF">339900</font>
</td>
<td bgcolor="#339933" height="20" width="30" align="center"><font color="#FFFFFF">339933</font>
</td>
<td bgcolor="#339966" height="20" width="30" align="center"><font color="#FFFFFF">339966</font>
</td>
<td bgcolor="#339999" height="20" width="30" align="center"><font color="#FFFFFF">339999</font>
</td>
<td bgcolor="#3399CC" height="20" width="30" align="center"><font color="#FFFFFF">3399CC</font>
</td>
<td bgcolor="#3399FF" height="20" width="30" align="center"><font color="#FFFFFF">3399FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#33CC00" height="20" width="30" align="center"> <font color="#FFFFFF">33CC00</font>
</td>
<td bgcolor="#33CC33" height="20" width="30" align="center"><font color="#FFFFFF">33CC33</font>
</td>
<td bgcolor="#33CC66" height="20" width="30" align="center"><font color="#FFFFFF">33CC66</font>
</td>
<td bgcolor="#33CC99" height="20" width="30" align="center"><font color="#FFFFFF">33CC99</font>
</td>
<td bgcolor="#33CCCC" height="20" width="30" align="center"><font color="#FFFFFF">33CCCC</font>
</td>
<td bgcolor="#33CCFF" height="20" width="30" align="center"><font color="#FFFFFF">33CCFF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#33FF00" height="20" width="30" align="center"> <font color="#FFFFFF">33FF00</font>
</td>
<td bgcolor="#33FF33" height="20" width="30" align="center"><font color="#FFFFFF">33FF33</font>
</td>
<td bgcolor="#33FF66" height="20" width="30" align="center"><font color="#FFFFFF">33FF66</font>
</td>
<td bgcolor="#33FF99" height="20" width="30" align="center"><font color="#FFFFFF">33FF99</font>
</td>
<td bgcolor="#33FFCC" height="20" width="30" align="center"><font color="#FFFFFF">33FFCC</font>
</td>
<td bgcolor="#33FFFF" height="20" width="30" align="center"><font color="#FFFFFF">33FFFF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#660000" height="20" width="30" align="center"> <font color="#FFFFFF">660000</font>
</td>
<td bgcolor="#660033" height="20" width="30" align="center"><font color="#FFFFFF">660033</font>
</td>
<td bgcolor="#660066" height="20" width="30" align="center"><font color="#FFFFFF">660066</font>
</td>
<td bgcolor="#660099" height="20" width="30" align="center"><font color="#FFFFFF">660099</font>
</td>
<td bgcolor="#6600CC" height="20" width="30" align="center"><font color="#FFFFFF">6600CC</font>
</td>
<td bgcolor="#6600FF" height="20" width="30" align="center"><font color="#FFFFFF">6600FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#663300" height="20" width="30" align="center"> <font color="#FFFFFF">663300</font>
</td>
<td bgcolor="#663333" height="20" width="30" align="center"><font color="#FFFFFF">663333</font>
</td>
<td bgcolor="#663366" height="20" width="30" align="center"><font color="#FFFFFF">663366</font>
</td>
<td bgcolor="#663399" height="20" width="30" align="center"><font color="#FFFFFF">663399</font>
</td>
<td bgcolor="#6633CC" height="20" width="30" align="center"><font color="#FFFFFF">6633CC</font>
</td>
<td bgcolor="#6633FF" height="20" width="30" align="center"><font color="#FFFFFF">6633FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#666600" height="20" width="30" align="center"> <font color="#FFFFFF">666600</font>
</td>
<td bgcolor="#666633" height="20" width="30" align="center"><font color="#FFFFFF">666633</font>
</td>
<td bgcolor="#666666" height="20" width="30" align="center"><font color="#FFFFFF">666666</font>
</td>
<td bgcolor="#666699" height="20" width="30" align="center"><font color="#FFFFFF">666699</font>
</td>
<td bgcolor="#6666CC" height="20" width="30" align="center"><font color="#FFFFFF">6666CC</font>
</td>
<td bgcolor="#6666FF" height="20" width="30" align="center"><font color="#FFFFFF">6666FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#669900" height="20" width="30" align="center"> <font color="#FFFFFF">669900</font>
</td>
<td bgcolor="#669933" height="20" width="30" align="center"><font color="#FFFFFF">669933</font>
</td>
<td bgcolor="#669966" height="20" width="30" align="center"><font color="#FFFFFF">669966</font>
</td>
<td bgcolor="#669999" height="20" width="30" align="center"><font color="#FFFFFF">669999</font>
</td>
<td bgcolor="#6699CC" height="20" width="30" align="center"><font color="#FFFFFF">6699CC</font>
</td>
<td bgcolor="#6699FF" height="20" width="30" align="center"><font color="#FFFFFF">6699FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#66CC00" height="20" width="30" align="center"> <font color="#FFFFFF">66CC00</font>
</td>
<td bgcolor="#66CC33" height="20" width="30" align="center"><font color="#FFFFFF">66CC33</font>
</td>
<td bgcolor="#66CC66" height="20" width="30" align="center"><font color="#FFFFFF">66CC66</font>
</td>
<td bgcolor="#66CC99" height="20" width="30" align="center"><font color="#FFFFFF">66CC99</font>
</td>
<td bgcolor="#66CCCC" height="20" width="30" align="center"><font color="#FFFFFF">66CCCC</font>
</td>
<td bgcolor="#66CCFF" height="20" width="30" align="center"><font color="#FFFFFF">66CCFF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#66FF00" height="20" width="30" align="center"> <font color="#FFFFFF">66FF00</font>
</td>
<td bgcolor="#66FF33" height="20" width="30" align="center"><font color="#FFFFFF">66FF33</font>
</td>
<td bgcolor="#66FF66" height="20" width="30" align="center"><font color="#FFFFFF">66FF66</font>
</td>
<td bgcolor="#66FF99" height="20" width="30" align="center"><font color="#FFFFFF">66FF99</font>
</td>
<td bgcolor="#66FFCC" height="20" width="30" align="center"><font color="#FFFFFF">66FFCC</font>
</td>
<td bgcolor="#66FFFF" height="20" width="30" align="center"><font color="#FFFFFF">66FFFF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#990000" height="20" width="30" align="center"> <font color="#FFFFFF">990000</font>
</td>
<td bgcolor="#990033" height="20" width="30" align="center"><font color="#FFFFFF">990033</font>
</td>
<td bgcolor="#990066" height="20" width="30" align="center"><font color="#FFFFFF">990066</font>
</td>
<td bgcolor="#990099" height="20" width="30" align="center"><font color="#FFFFFF">990099</font>
</td>
<td bgcolor="#9900CC" height="20" width="30" align="center"><font color="#FFFFFF">9900CC</font>
</td>
<td bgcolor="#9900FF" height="20" width="30" align="center"><font color="#FFFFFF">9900FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#993300" height="20" width="30" align="center"> <font color="#FFFFFF">993300</font>
</td>
<td bgcolor="#993333" height="20" width="30" align="center"><font color="#FFFFFF">993333</font>
</td>
<td bgcolor="#993366" height="20" width="30" align="center"><font color="#FFFFFF">993366</font>
</td>
<td bgcolor="#993399" height="20" width="30" align="center"><font color="#FFFFFF">993399</font>
</td>
<td bgcolor="#9933CC" height="20" width="30" align="center"><font color="#FFFFFF">9933CC</font>
</td>
<td bgcolor="#9933FF" height="20" width="30" align="center"><font color="#FFFFFF">9933FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#996600" height="20" width="30" align="center"> <font color="#FFFFFF">996600</font>
</td>
<td bgcolor="#996633" height="20" width="30" align="center"><font color="#FFFFFF">996633</font>
</td>
<td bgcolor="#996666" height="20" width="30" align="center"><font color="#FFFFFF">996666</font>
</td>
<td bgcolor="#996699" height="20" width="30" align="center"><font color="#FFFFFF">996699</font>
</td>
<td bgcolor="#9966CC" height="20" width="30" align="center"><font color="#FFFFFF">9966CC</font>
</td>
<td bgcolor="#9966FF" height="20" width="30" align="center"><font color="#FFFFFF">9966FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#999900" height="20" width="30" align="center"> <font color="#FFFFFF">999900</font>
</td>
<td bgcolor="#999933" height="20" width="30" align="center"><font color="#FFFFFF">999933</font>
</td>
<td bgcolor="#999966" height="20" width="30" align="center"><font color="#FFFFFF">999966</font>
</td>
<td bgcolor="#999999" height="20" width="30" align="center"><font color="#FFFFFF">999999</font>
</td>
<td bgcolor="#9999CC" height="20" width="30" align="center"><font color="#FFFFFF">9999CC</font>
</td>
<td bgcolor="#9999FF" height="20" width="30" align="center"><font color="#FFFFFF">9999FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#99CC00" height="20" width="30" align="center"> <font color="#FFFFFF">99CC00</font>
</td>
<td bgcolor="#99CC33" height="20" width="30" align="center"><font color="#FFFFFF">99CC33</font>
</td>
<td bgcolor="#99CC66" height="20" width="30" align="center"><font color="#FFFFFF">99CC66</font>
</td>
<td bgcolor="#99CC99" height="20" width="30" align="center"><font color="#FFFFFF">99CC99</font>
</td>
<td bgcolor="#99CCCC" height="20" width="30" align="center"><font color="#FFFFFF">99CCCC</font>
</td>
<td bgcolor="#99CCFF" height="20" width="30" align="center"><font color="#FFFFFF">99CCFF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#99FF00" height="20" width="30" align="center"> <font color="#FFFFFF">99FF00</font>
</td>
<td bgcolor="#99FF33" height="20" width="30" align="center"><font color="#FFFFFF">99FF33</font>
</td>
<td bgcolor="#99FF66" height="20" width="30" align="center"><font color="#FFFFFF">99FF66</font>
</td>
<td bgcolor="#99FF99" height="20" width="30" align="center"><font color="#FFFFFF">99FF99</font>
</td>
<td bgcolor="#99FFCC" height="20" width="30" align="center"><font color="#FFFFFF">99FFCC</font>
</td>
<td bgcolor="#99FFFF" height="20" width="30" align="center"><font color="#FFFFFF">99FFFF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#CC0000" height="20" width="30" align="center"> <font color="#FFFFFF">CC0000</font>
</td>
<td bgcolor="#CC0033" height="20" width="30" align="center"><font color="#FFFFFF">CC0033</font>
</td>
<td bgcolor="#CC0066" height="20" width="30" align="center"><font color="#FFFFFF">CC0066</font>
</td>
<td bgcolor="#CC0099" height="20" width="30" align="center"><font color="#FFFFFF">CC0099</font>
</td>
<td bgcolor="#CC00CC" height="20" width="30" align="center"><font color="#FFFFFF">CC00CC</font>
</td>
<td bgcolor="#CC00FF" height="20" width="30" align="center"><font color="#FFFFFF">CC00FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#CC3300" height="20" width="30" align="center"> <font color="#FFFFFF">CC3300</font>
</td>
<td bgcolor="#CC3333" height="20" width="30" align="center"><font color="#FFFFFF">CC3333</font>
</td>
<td bgcolor="#CC3366" height="20" width="30" align="center"><font color="#FFFFFF">CC3366</font>
</td>
<td bgcolor="#CC3399" height="20" width="30" align="center"><font color="#FFFFFF">CC3399</font>
</td>
<td bgcolor="#CC33CC" height="20" width="30" align="center"><font color="#FFFFFF">CC33CC</font>
</td>
<td bgcolor="#CC33FF" height="20" width="30" align="center"><font color="#FFFFFF">CC33FF</font>
</td>
</tr>

<tr height="20">
<td bgcolor="#CC6600" height="20" width="30" align="center"> <font color="#FFFFFF">CC6600</font>
</td>
<td bgcolor="#CC6633" height="20" width="30" align="center"><font color="#FFFFFF">CC6633</font>
</td>
<td bgcolor="#CC6666" height="20" width="30" align="center"><font color="#FFFFFF">CC6666</font>
</td>
<td bgcolor="#CC6699" height="20" width="30" align="center"><font color="#FFFFFF">CC6699</font>
</td>
<td bgcolor="#CC66CC" height="20" width="30" align="center"><font color="#FFFFFF">CC66CC</font>
</td>
<td bgcolor="#CC66FF" height="20" width="30" align="center"><font color="#FFFFFF">CC66FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#CC9900" height="20" width="30" align="center"> <font color="#FFFFFF">CC9900</font>
</td>
<td bgcolor="#CC9933" height="20" width="30" align="center"><font color="#FFFFFF">CC9933</font>
</td>
<td bgcolor="#CC9966" height="20" width="30" align="center"><font color="#FFFFFF">CC9966</font>
</td>
<td bgcolor="#CC9999" height="20" width="30" align="center"><font color="#FFFFFF">CC9999</font>
</td>
<td bgcolor="#CC99CC" height="20" width="30" align="center"><font color="#FFFFFF">CC99CC</font>
</td>
<td bgcolor="#CC99FF" height="20" width="30" align="center"><font color="#FFFFFF">CC99FF</font>
</td>
</tr>



<tr height="20">
<td bgcolor="#CCCC00" height="20" width="30" align="center"> <font color="#FFFFFF">CCCC00</font>
</td>
<td bgcolor="#CCCC33" height="20" width="30" align="center"><font color="#FFFFFF">CCCC33</font>
</td>
<td bgcolor="#CCCC66" height="20" width="30" align="center"><font color="#FFFFFF">CCCC66</font>
</td>
<td bgcolor="#CCCC99" height="20" width="30" align="center"><font color="#FFFFFF">CCCC99</font>
</td>
<td bgcolor="#CCCCCC" height="20" width="30" align="center"><font color="#FFFFFF">CCCCCC</font>
</td>
<td bgcolor="#CCCCFF" height="20" width="30" align="center"><font color="#FFFFFF">CCCCFF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#CCFF00" height="20" width="30" align="center"> <font color="#FFFFFF">CCFF00</font>
</td>
<td bgcolor="#CCFF33" height="20" width="30" align="center"><font color="#FFFFFF">CCFF33</font>
</td>
<td bgcolor="#CCFF66" height="20" width="30" align="center"><font color="#FFFFFF">CCFF66</font>
</td>
<td bgcolor="#CCFF99" height="20" width="30" align="center"><font color="#FFFFFF">CCFF99</font>
</td>
<td bgcolor="#CCFFCC" height="20" width="30" align="center"><font color="#FFFFFF">CCFFCC</font>
</td>
<td bgcolor="#CCFFFF" height="20" width="30" align="center"><font color="#FFFFFF">CCFFFF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#FF0000" height="20" width="30" align="center"> <font color="#FFFFFF">FF0000</font>
</td>
<td bgcolor="#FF0033" height="20" width="30" align="center"><font color="#FFFFFF">FF0033</font>
</td>
<td bgcolor="#FF0066" height="20" width="30" align="center"><font color="#FFFFFF">FF0066</font>
</td>
<td bgcolor="#FF0099" height="20" width="30" align="center"><font color="#FFFFFF">FF0099</font>
</td>
<td bgcolor="#FF00CC" height="20" width="30" align="center"><font color="#FFFFFF">FF00CC</font>
</td>
<td bgcolor="#FF00FF" height="20" width="30" align="center"><font color="#FFFFFF">FF00FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#FF3300" height="20" width="30" align="center"> <font color="#FFFFFF">FF3300</font>
</td>
<td bgcolor="#FF3333" height="20" width="30" align="center"><font color="#FFFFFF">FF3333</font>
</td>
<td bgcolor="#FF3366" height="20" width="30" align="center"><font color="#FFFFFF">FF3366</font>
</td>
<td bgcolor="#FF3399" height="20" width="30" align="center"><font color="#FFFFFF">FF3399</font>
</td>
<td bgcolor="#FF33CC" height="20" width="30" align="center"><font color="#FFFFFF">FF33CC</font>
</td>
<td bgcolor="#FF33FF" height="20" width="30" align="center"><font color="#FFFFFF">FF33FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#FF6600" height="20" width="30" align="center"> <font color="#FFFFFF">FF6600</font>
</td>
<td bgcolor="#FF6633" height="20" width="30" align="center"><font color="#FFFFFF">FF6633</font>
</td>
<td bgcolor="#FF6666" height="20" width="30" align="center"><font color="#FFFFFF">FF6666</font>
</td>
<td bgcolor="#FF6699" height="20" width="30" align="center"><font color="#FFFFFF">FF6699</font>
</td>
<td bgcolor="#FF66CC" height="20" width="30" align="center"><font color="#FFFFFF">FF66CC</font>
</td>
<td bgcolor="#FF66FF" height="20" width="30" align="center"><font color="#FFFFFF">FF66FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#FF9900" height="20" width="30" align="center"> <font color="#FFFFFF">FF9900</font>
</td>
<td bgcolor="#FF9933" height="20" width="30" align="center"><font color="#FFFFFF">FF9933</font>
</td>
<td bgcolor="#FF9966" height="20" width="30" align="center"><font color="#FFFFFF">FF9966</font>
</td>
<td bgcolor="#FF9999" height="20" width="30" align="center"><font color="#FFFFFF">FF9999</font>
</td>
<td bgcolor="#FF99CC" height="20" width="30" align="center"><font color="#FFFFFF">FF99CC</font>
</td>
<td bgcolor="#FF99FF" height="20" width="30" align="center"><font color="#FFFFFF">FF99FF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#FFCC00" height="20" width="30" align="center"> <font color="#FFFFFF">FFCC00</font>
</td>
<td bgcolor="#FFCC33" height="20" width="30" align="center"><font color="#FFFFFF">FFCC33</font>
</td>
<td bgcolor="#FFCC66" height="20" width="30" align="center"><font color="#FFFFFF">FFCC66</font>
</td>
<td bgcolor="#FFCC99" height="20" width="30" align="center"><font color="#FFFFFF">FFCC99</font>
</td>
<td bgcolor="#FFCCCC" height="20" width="30" align="center"><font color="#FFFFFF">FFCCCC</font>
</td>
<td bgcolor="#FFCCFF" height="20" width="30" align="center"><font color="#FFFFFF">FFCCFF</font>
</td>
</tr>


<tr height="20">
<td bgcolor="#FFFF00" height="20" width="30" align="center"> <font color="#FFFFFF">FFFF00</font>
</td>
<td bgcolor="#FFFF33" height="20" width="30" align="center"><font color="#FFFFFF">FFFF33</font>
</td>
<td bgcolor="#FFFF66" height="20" width="30" align="center"><font color="#FFFFFF">FFFF66</font>
</td>
<td bgcolor="#FFFF99" height="20" width="30" align="center"><font color="#FFFFFF">FFFF99</font>
</td>
<td bgcolor="#FFFFCC" height="20" width="30" align="center"><font color="#FFFFFF">FFFFCC</font>
</td>
<td bgcolor="#FFFFFF" height="20" width="30" align="center"><font color="#oooooo">FFFFFF</font>
</td>
</tr>

</table>


<br><br>
      <br /><br />


               
            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="#">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTML.aspx">Next Chapter » Update SQL</a></div>
            </div>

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
