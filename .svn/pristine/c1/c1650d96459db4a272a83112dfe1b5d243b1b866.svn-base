<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HTMLFundaColors.aspx.cs" Inherits="Funda_HTML_HTMLFundaColors" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Colors </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css" />
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <%--<script language="javascript">

        function RefreshParent(Path) {

            if (Path != '')
                document.getElementById('HTMLIframe').src = Path;
            else
                document.getElementById('HTMLIframe').src = 'HTMLHomeExample1.html';
        }

    </script>--%>

</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;">

<form id="form1" runat="server">

<div id="top">
	<%
        //Top Banner Image     
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLFundaColors.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLFundaColors.aspx"));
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

            <br />

            <%--<h1 class="mainheading">Learn From - <span class="style_h1"> HTML Tutorial</span></h1>--%>
            <!-- Error message from other pages -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLLayouts.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLFundaColorNames.aspx">Next Chapter » </a></div>
            </div>
            <br />

            <div class="runtext15">

            <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Colors </span></h2> 
            <br />

            The HTML Colors are denoted using the Hexadecimal value or by providing the RGB value. The Hexadecimal values for
            Red is #FF0000, Green is #00FF00 and Blue is #0000FF. The RGB values are Red is rgb(255,0,0), Green is rgb(0,255,0) and
            Blue is rgb(0,0,255).
            <br /><br />
            
            There are totally 256 X 256 X 256 colors that are available that is more than 16 million colors.
            <br /><br />

            <h2 class="subheading">HTML Basic Colors</h2> 
            <br />

            To set the color you can use color Names. There are 16 different color names that are provided by the W3C.
            <br /><br />

            <table width="100%">
                <tr>
                    <td bgcolor="Black" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">Black</td>
                    <td bgcolor="Green" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">Green</td>
                    <td bgcolor="Olive" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">Olive</td>
                    <td bgcolor="Silver" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">Silver</td>
                </tr>
                <tr>
                    <td bgcolor="Gray" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">Gray</td>
                    <td bgcolor="Lime" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">Lime</td>
                    <td bgcolor="Yellow" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">Yellow</td>
                    <td bgcolor="White" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">White</td>
                </tr>
                <tr>
                    <td bgcolor="Red" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">Red</td>
                    <td bgcolor="Purple" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">Purple</td>
                    <td bgcolor="Navy" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">Navy</td>
                    <td bgcolor="Aqua" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">Aqua</td>
                </tr>
                <tr>
                    <td bgcolor="Maroon" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">Maroon</td>
                    <td bgcolor="Teal" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">Teal</td>
                    <td bgcolor="Blue" height="20" width="50"></td>
                    <td height="20" width="100" class="runtext15">Blue</td>
                    <td bgcolor="Fuchsia" height="20" width="50"></td>
                    <td height="20" width="100">Fuchsia</td>
                </tr>
            </table>

            <br /><br />

            <h2 class="subheading">HTML Basic Colors - Hex Codes and RGB Values</h2> 
            <br />

            The Hexadecimal value is a 6 digit value. The first two digits represent the Red, the next two digits represent
            Green and the last two digits represent the Blue. 
            <br /><br />

            The RGB values take three values, one for Red, Green and Blue. Their value ranges from 0 to 255 or can be provided as percentage.
            <br /><br />

            <table border="1"  cellpadding="5" width="75%" align="center" style="border-color: #086D9C; border-collapse:collapse;">
                <tr>
                    <th width="33%" class="tableheader">Color</th>
                    <th width="33%" class="tableheader">Hex Code</th>
                    <th width="33%" class="tableheader">RGB Value</th>
                </tr>
                <tr>
                    <td style="background-color:#000000" class="tablerows">&nbsp;</td>
                    <td class="tablerows">#000000</td>
                    <td class="tablerows">rgb(0,0,0)</td>
                </tr>
                <tr>
                    <td style="background-color:#FF0000" class="tablerows">&nbsp;</td>
                    <td class="tablerows">#FF0000</td>
                    <td class="tablerows">rgb(255,0,0)</td>
                </tr>
                <tr>
                    <td style="background-color:#00FF00" class="tablerows">&nbsp;</td>
                    <td class="tablerows">#00FF00</td>
                    <td class="tablerows">rgb(0,255,0)</td>
                </tr>
                <tr>
                    <td style="background-color:#0000FF" class="tablerows">&nbsp;</td>
                    <td class="tablerows">#0000FF</td>
                    <td class="tablerows">rgb(0,0,255)</td>
                </tr>
                <tr>
                    <td style="background-color:#FFFF00" class="tablerows">&nbsp;</td>
                    <td class="tablerows">#FFFF00</td>
                    <td class="tablerows">rgb(255,255,0)</td>
                </tr>
                <tr>
                    <td style="background-color:#00FFFF" class="tablerows">&nbsp;</td>
                    <td class="tablerows">#00FFFF</td>
                    <td class="tablerows">rgb(0,255,255)</td>
                </tr>
                <tr>
                    <td style="background-color:#FF00FF" class="tablerows">&nbsp;</td>
                    <td class="tablerows">#FF00FF</td>
                    <td class="tablerows">rgb(255,0,255)</td>
                </tr>
                <tr>
                    <td style="background-color:#C0C0C0" class="tablerows">&nbsp;</td>
                    <td class="tablerows">#C0C0C0</td>
                    <td class="tablerows">rgb(192,192,192)</td>
                </tr>
                <tr>
                    <td style="background-color:#FFFFFF" class="tablerows">&nbsp;</td>
                    <td class="tablerows">#FFFFFF</td>
                    <td class="tablerows">rgb(255,255,255)</td>
                  </tr>            
            </table>
            <br /> 

            <h2 class="subheading">Browser Safe Colors</h2> 
            <br />

            In the beginning of computers only 256 colors were available, then 216 "Bowser Safe Colors" were introduced. This was
            made available so that all the computers would display these colors easily. Now the computers have become advanced and they 
            can display any color choosen.
            <br /><br />

            Shown Below is the 216  "Bowser Safe Colors".
            <br /><br />

            <table width="95%" align="center">
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#000000">000000</td>
                  <td style="text-align:center;color:#ffffff;background-color:#000033">000033</td>
                  <td style="text-align:center;color:#ffffff;background-color:#000066">000066</td>
                  <td style="text-align:center;color:#ffffff;background-color:#000099">000099</td>
                  <td style="text-align:center;color:#ffffff;background-color:#0000cc">0000CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#0000ff">0000FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#003300">003300</td>
                  <td style="text-align:center;color:#ffffff;background-color:#003333">003333</td>
                  <td style="text-align:center;color:#ffffff;background-color:#003366">003366</td>
                  <td style="text-align:center;color:#ffffff;background-color:#003399">003399</td>
                  <td style="text-align:center;color:#ffffff;background-color:#0033cc">0033CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#0033ff">0033FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#006600">006600</td>
                  <td style="text-align:center;color:#ffffff;background-color:#006633">006633</td>
                  <td style="text-align:center;color:#ffffff;background-color:#006666">006666</td>
                  <td style="text-align:center;color:#ffffff;background-color:#006699">006699</td>
                  <td style="text-align:center;color:#ffffff;background-color:#0066cc">0066CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#0066ff">0066FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#009900">009900</td>
                  <td style="text-align:center;background-color:#009933">009933</td>
                  <td style="text-align:center;background-color:#009966">009966</td>
                  <td style="text-align:center;background-color:#009999">009999</td>
                  <td style="text-align:center;background-color:#0099cc">0099CC</td>
                  <td style="text-align:center;background-color:#0099ff">0099FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#00cc00">00CC00</td>
                  <td style="text-align:center;background-color:#00cc33">00CC33</td>
                  <td style="text-align:center;background-color:#00cc66">00CC66</td>
                  <td style="text-align:center;background-color:#00cc99">00CC99</td>
                  <td style="text-align:center;background-color:#00cccc">00CCCC</td>
                  <td style="text-align:center;background-color:#00ccff">00CCFF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#00ff00">00FF00</td>
                  <td style="text-align:center;background-color:#00ff33">00FF33</td>
                  <td style="text-align:center;background-color:#00ff66">00FF66</td>
                  <td style="text-align:center;background-color:#00ff99">00FF99</td>
                  <td style="text-align:center;background-color:#00ffcc">00FFCC</td>
                  <td style="text-align:center;background-color:#00ffff">00FFFF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#330000">330000</td>
                  <td style="text-align:center;color:#ffffff;background-color:#330033">330033</td>
                  <td style="text-align:center;color:#ffffff;background-color:#330066">330066</td>
                  <td style="text-align:center;color:#ffffff;background-color:#330099">330099</td>
                  <td style="text-align:center;color:#ffffff;background-color:#3300cc">3300CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#3300ff">3300FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#333300">333300</td>
                  <td style="text-align:center;color:#ffffff;background-color:#333333">333333</td>
                  <td style="text-align:center;color:#ffffff;background-color:#333366">333366</td>
                  <td style="text-align:center;color:#ffffff;background-color:#333399">333399</td>
                  <td style="text-align:center;color:#ffffff;background-color:#3333cc">3333CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#3333ff">3333FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#336600">336600</td>
                  <td style="text-align:center;color:#ffffff;background-color:#336633">336633</td>
                  <td style="text-align:center;color:#ffffff;background-color:#336666">336666</td>
                  <td style="text-align:center;color:#ffffff;background-color:#336699">336699</td>
                  <td style="text-align:center;color:#ffffff;background-color:#3366cc">3366CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#3366ff">3366FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#339900">339900</td>
                  <td style="text-align:center;background-color:#339933">339933</td>
                  <td style="text-align:center;background-color:#339966">339966</td>
                  <td style="text-align:center;background-color:#339999">339999</td>
                  <td style="text-align:center;background-color:#3399cc">3399CC</td>
                  <td style="text-align:center;background-color:#3399ff">3399FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#33cc00">33CC00</td>
                  <td style="text-align:center;background-color:#33cc33">33CC33</td>
                  <td style="text-align:center;background-color:#33cc66">33CC66</td>
                  <td style="text-align:center;background-color:#33cc99">33CC99</td>
                  <td style="text-align:center;background-color:#33cccc">33CCCC</td>
                  <td style="text-align:center;background-color:#33ccff">33CCFF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#33ff00">33FF00</td>
                  <td style="text-align:center;background-color:#33ff33">33FF33</td>
                  <td style="text-align:center;background-color:#33ff66">33FF66</td>
                  <td style="text-align:center;background-color:#33ff99">33FF99</td>
                  <td style="text-align:center;background-color:#33ffcc">33FFCC</td>
                  <td style="text-align:center;background-color:#33ffff">33FFFF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#660000">660000</td>
                  <td style="text-align:center;color:#ffffff;background-color:#660033">660033</td>
                  <td style="text-align:center;color:#ffffff;background-color:#660066">660066</td>
                  <td style="text-align:center;color:#ffffff;background-color:#660099">660099</td>
                  <td style="text-align:center;color:#ffffff;background-color:#6600cc">6600CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#6600ff">6600FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#663300">663300</td>
                  <td style="text-align:center;color:#ffffff;background-color:#663333">663333</td>
                  <td style="text-align:center;color:#ffffff;background-color:#663366">663366</td>
                  <td style="text-align:center;color:#ffffff;background-color:#663399">663399</td>
                  <td style="text-align:center;color:#ffffff;background-color:#6633cc">6633CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#6633ff">6633FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#666600">666600</td>
                  <td style="text-align:center;color:#ffffff;background-color:#666633">666633</td>
                  <td style="text-align:center;color:#ffffff;background-color:#666666">666666</td>
                  <td style="text-align:center;color:#ffffff;background-color:#666699">666699</td>
                  <td style="text-align:center;color:#ffffff;background-color:#6666cc">6666CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#6666ff">6666FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#669900">669900</td>
                  <td style="text-align:center;background-color:#669933">669933</td>
                  <td style="text-align:center;background-color:#669966">669966</td>
                  <td style="text-align:center;background-color:#669999">669999</td>
                  <td style="text-align:center;background-color:#6699cc">6699CC</td>
                  <td style="text-align:center;background-color:#6699ff">6699FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#66cc00">66CC00</td>
                  <td style="text-align:center;background-color:#66cc33">66CC33</td>
                  <td style="text-align:center;background-color:#66cc66">66CC66</td>
                  <td style="text-align:center;background-color:#66cc99">66CC99</td>
                  <td style="text-align:center;background-color:#66cccc">66CCCC</td>
                  <td style="text-align:center;background-color:#66ccff">66CCFF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#66ff00">66FF00</td>
                  <td style="text-align:center;background-color:#66ff33">66FF33</td>
                  <td style="text-align:center;background-color:#66ff66">66FF66</td>
                  <td style="text-align:center;background-color:#66ff99">66FF99</td>
                  <td style="text-align:center;background-color:#66ffcc">66FFCC</td>
                  <td style="text-align:center;background-color:#66ffff">66FFFF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#990000">990000</td>
                  <td style="text-align:center;color:#ffffff;background-color:#990033">990033</td>
                  <td style="text-align:center;color:#ffffff;background-color:#990066">990066</td>
                  <td style="text-align:center;color:#ffffff;background-color:#990099">990099</td>
                  <td style="text-align:center;color:#ffffff;background-color:#9900cc">9900CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#9900ff">9900FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#993300">993300</td>
                  <td style="text-align:center;color:#ffffff;background-color:#993333">993333</td>
                  <td style="text-align:center;color:#ffffff;background-color:#993366">993366</td>
                  <td style="text-align:center;color:#ffffff;background-color:#993399">993399</td>
                  <td style="text-align:center;color:#ffffff;background-color:#9933cc">9933CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#9933ff">9933FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#996600">996600</td>
                  <td style="text-align:center;color:#ffffff;background-color:#996633">996633</td>
                  <td style="text-align:center;color:#ffffff;background-color:#996666">996666</td>
                  <td style="text-align:center;color:#ffffff;background-color:#996699">996699</td>
                  <td style="text-align:center;color:#ffffff;background-color:#9966cc">9966CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#9966ff">9966FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#999900">999900</td>
                  <td style="text-align:center;background-color:#999933">999933</td>
                  <td style="text-align:center;background-color:#999966">999966</td>
                  <td style="text-align:center;background-color:#999999">999999</td>
                  <td style="text-align:center;background-color:#9999cc">9999CC</td>
                  <td style="text-align:center;background-color:#9999ff">9999FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#99cc00">99CC00</td>
                  <td style="text-align:center;background-color:#99cc33">99CC33</td>
                  <td style="text-align:center;background-color:#99cc66">99CC66</td>
                  <td style="text-align:center;background-color:#99cc99">99CC99</td>
                  <td style="text-align:center;background-color:#99cccc">99CCCC</td>
                  <td style="text-align:center;background-color:#99ccff">99CCFF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#99ff00">99FF00</td>
                  <td style="text-align:center;background-color:#99ff33">99FF33</td>
                  <td style="text-align:center;background-color:#99ff66">99FF66</td>
                  <td style="text-align:center;background-color:#99ff99">99FF99</td>
                  <td style="text-align:center;background-color:#99ffcc">99FFCC</td>
                  <td style="text-align:center;background-color:#99ffff">99FFFF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#cc0000">CC0000</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc0033">CC0033</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc0066">CC0066</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc0099">CC0099</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc00cc">CC00CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc00ff">CC00FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#cc3300">CC3300</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc3333">CC3333</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc3366">CC3366</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc3399">CC3399</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc33cc">CC33CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc33ff">CC33FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#cc6600">CC6600</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc6633">CC6633</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc6666">CC6666</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc6699">CC6699</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc66cc">CC66CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#cc66ff">CC66FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#cc9900">CC9900</td>
                  <td style="text-align:center;background-color:#cc9933">CC9933</td>
                  <td style="text-align:center;background-color:#cc9966">CC9966</td>
                  <td style="text-align:center;background-color:#cc9999">CC9999</td>
                  <td style="text-align:center;background-color:#cc99cc">CC99CC</td>
                  <td style="text-align:center;background-color:#cc99ff">CC99FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#cccc00">CCCC00</td>
                  <td style="text-align:center;background-color:#cccc33">CCCC33</td>
                  <td style="text-align:center;background-color:#cccc66">CCCC66</td>
                  <td style="text-align:center;background-color:#cccc99">CCCC99</td>
                  <td style="text-align:center;background-color:#cccccc">CCCCCC</td>
                  <td style="text-align:center;background-color:#ccccff">CCCCFF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#ccff00">CCFF00</td>
                  <td style="text-align:center;background-color:#ccff33">CCFF33</td>
                  <td style="text-align:center;background-color:#ccff66">CCFF66</td>
                  <td style="text-align:center;background-color:#ccff99">CCFF99</td>
                  <td style="text-align:center;background-color:#ccffcc">CCFFCC</td>
                  <td style="text-align:center;background-color:#ccffff">CCFFFF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#ff0000">FF0000</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff0033">FF0033</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff0066">FF0066</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff0099">FF0099</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff00cc">FF00CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff00ff">FF00FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#ff3300">FF3300</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff3333">FF3333</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff3366">FF3366</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff3399">FF3399</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff33cc">FF33CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff33ff">FF33FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;color:#ffffff;background-color:#ff6600">FF6600</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff6633">FF6633</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff6666">FF6666</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff6699">FF6699</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff66cc">FF66CC</td>
                  <td style="text-align:center;color:#ffffff;background-color:#ff66ff">FF66FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#ff9900">FF9900</td>
                  <td style="text-align:center;background-color:#ff9933">FF9933</td>
                  <td style="text-align:center;background-color:#ff9966">FF9966</td>
                  <td style="text-align:center;background-color:#ff9999">FF9999</td>
                  <td style="text-align:center;background-color:#ff99cc">FF99CC</td>
                  <td style="text-align:center;background-color:#ff99ff">FF99FF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#ffcc00">FFCC00</td>
                  <td style="text-align:center;background-color:#ffcc33">FFCC33</td>
                  <td style="text-align:center;background-color:#ffcc66">FFCC66</td>
                  <td style="text-align:center;background-color:#ffcc99">FFCC99</td>
                  <td style="text-align:center;background-color:#ffcccc">FFCCCC</td>
                  <td style="text-align:center;background-color:#ffccff">FFCCFF</td>
                </tr>
                <tr>
                  <td style="text-align:center;background-color:#ffff00">FFFF00</td>
                  <td style="text-align:center;background-color:#ffff33">FFFF33</td>
                  <td style="text-align:center;background-color:#ffff66">FFFF66</td>
                  <td style="text-align:center;background-color:#ffff99">FFFF99</td>
                  <td style="text-align:center;background-color:#ffffcc">FFFFCC</td>
                  <td style="text-align:center;background-color:#ffffff">FFFFFF</td>
                </tr>
            </table>

            </div>  <!-- closing  -->

            <br /><br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLLayouts.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLFundaColorNames.aspx">Next Chapter » </a></div>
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