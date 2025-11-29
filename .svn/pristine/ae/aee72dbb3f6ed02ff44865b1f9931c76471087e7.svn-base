<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FloatingMenu22.aspx.cs" Inherits="SampleCode_FloatingMenu22" %>

<html>
<body>
<center>
<body>
<center>
<p>
<body bgcolor=#330000>
 
<font size="5">
<font face="Comic Sans">
<font color="silver">
Works Cited
<font size=3>
<p>

<table align=center>
<table width=500>
<td>
<td align=middle>
<font size=3>
Cross, Suzanne.  <i>Julius Caesar: The Last Dictator</i>.  [Online [2001-2005] Accessed May 10, 2005] <br><a href=http://heraklia.fws1.com>http://heraklia.fws1.com/</a>
<p>
<i>Julius Caesar, Gaius</i>.  <u>The Oxford Classical Dictionary</u> ed. Hornblower, Simon and Antony Spawforth.  London: Oxford University Press. 2003.
<p>
Suetonius Tranquillus, Gaius.  trans, Robert Graves. <u>The Twelve Caesars</u>. London: Penguin Books.  1957.



<script>
    if (!document.layers)
        document.write('<div id="divStayTopLeft" style="position:absolute">')
</script>

<layer id="divStayTopLeft">

<!--EDIT BELOW CODE TO YOUR OWN MENU-->
<table border="1" width="165" cellspacing="0" cellpadding="5">
  <tr>
    <td width="100%" bgcolor=#330000>
      <p align="center"><b><font size="4"><font color=silver>Menu</font></b></td>
  </tr>
  <tr>
    <td width="100%" bgcolor=#330000>
      <p align="left"> <font color=silver><BODY bgcolor="#330000" TEXT="silver" LINK="silver" VLINK="gray" ALINK="darkgoldenrod">
<font size="3" color="silver">
<li><a href="http://www.angelfire.com/empire2/thefirstcaesar/index.html">Index</a><br>
<li><a href="http://www.angelfire.com/empire2/thefirstcaesar/historical">Historical Caesar</a><br> 
<li><a href="http://www.angelfire.com/empire2/thefirstcaesar/spartacus">Spartacus</a><br>
             <li><a href="http://www.angelfire.com/empire2/thefirstcaesar/cleopatra">Cleopatra</a><br>
       <li><a href="http://www.angelfire.com/empire2/thefirstcaesar/juliuscaesar">Julius Caesar</a><br>
       <li><a href="http://www.angelfire.com/empire2/thefirstcaesar/workscited">Works Cited</a></td>
  </tr>
</table>
<!--END OF EDIT-->

</layer>


<script type="text/javascript">

    /*
    Floating Menu script-  Roy Whittle (http://www.javascript-fx.com/)
    Script featured on/available at http://www.dynamicdrive.com/
    This notice must stay intact for use
    */

    //Enter "frombottom" or "fromtop"
    var verticalpos = "fromtop"

    if (!document.layers)
        document.write('</div>')

    function JSFX_FloatTopDiv() {
        var startX = 3,
	startY = 150;
        var ns = (navigator.appName.indexOf("Netscape") != -1);
        var d = document;
        function ml(id) {
            var el = d.getElementById ? d.getElementById(id) : d.all ? d.all[id] : d.layers[id];
            if (d.layers) el.style = el;
            el.sP = function (x, y) { this.style.left = x; this.style.top = y; };
            el.x = startX;
            if (verticalpos == "fromtop")
                el.y = startY;
            else {
                el.y = ns ? pageYOffset + innerHeight : document.body.scrollTop + document.body.clientHeight;
                el.y -= startY;
            }
            return el;
        }
        window.stayTopLeft = function () {
            if (verticalpos == "fromtop") {
                var pY = ns ? pageYOffset : document.body.scrollTop;
                ftlObj.y += (pY + startY - ftlObj.y) / 8;
            }
            else {
                var pY = ns ? pageYOffset + innerHeight : document.body.scrollTop + document.body.clientHeight;
                ftlObj.y += (pY - startY - ftlObj.y) / 8;
            }
            ftlObj.sP(ftlObj.x, ftlObj.y);
            setTimeout("stayTopLeft()", 10);
        }
        ftlObj = ml("divStayTopLeft");
        stayTopLeft();
    }
    JSFX_FloatTopDiv();
</script>


<p>
</td>
</table>


</body>
</html>

