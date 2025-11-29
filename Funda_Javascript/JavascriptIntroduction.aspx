<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="JavascriptIntroduction.aspx.cs" Inherits="Funda_Javascript_JavascriptIntroduction" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsJavascriptFundaMenu objSQLFundasCommon = new clsJavascriptFundaMenu();
        Response.Write(objSQLFundasCommon.JavascriptMetaTags());
    %>

    <title> Javascript Introduction </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css" />
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

<script language="javascript">

    function RefreshParent() {

        document.getElementById('HTMLIframe').src = 'JavascriptIntroductionEx1.html';
        document.getElementById('Iframe1').src = 'JavascriptIntroductionEx2.html';
        document.getElementById('Iframe2').src = 'JavascriptIntroductionEx3.html';
        document.getElementById('Iframe3').src = 'JavascriptIntroductionEx4.html';
    }

    function RefreshParent1(Path) {

        document.getElementById('HTMLIframe').src = Path;
        document.getElementById('Iframe1').src = 'JavascriptIntroductionEx2.html';
        document.getElementById('Iframe2').src = 'JavascriptIntroductionEx3.html';
        document.getElementById('Iframe3').src = 'JavascriptIntroductionEx4.html';
    }

    function RefreshParent2(Path) {

        document.getElementById('HTMLIframe').src = 'JavascriptIntroductionEx1.html';
        document.getElementById('Iframe1').src = Path;
        document.getElementById('Iframe2').src = 'JavascriptIntroductionEx3.html';
        document.getElementById('Iframe3').src = 'JavascriptIntroductionEx4.html';
    }

    function RefreshParent3(Path) {

        document.getElementById('HTMLIframe').src = 'JavascriptIntroductionEx1.html';
        document.getElementById('Iframe1').src = 'JavascriptIntroductionEx2.html';
        document.getElementById('Iframe2').src = Path;
        document.getElementById('Iframe3').src = 'JavascriptIntroductionEx4.html';
    }

    function RefreshParent4(Path) {

        document.getElementById('HTMLIframe').src = 'JavascriptIntroductionEx1.html';
        document.getElementById('Iframe1').src = 'JavascriptIntroductionEx2.html';
        document.getElementById('Iframe2').src = 'JavascriptIntroductionEx3.html';
        document.getElementById('Iframe3').src = Path;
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_Javascript/JavascriptHome.aspx"));        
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
                clsJavascriptFundaMenu objclsJavascriptFundaMenu = new clsJavascriptFundaMenu();

                Response.Write(objclsJavascriptFundaMenu.GetJavascriptTutorialLeftMenu("JavascriptIntroduction.aspx"));
                objclsJavascriptFundaMenu = null;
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
            <div class="Previous"><a class="topic" href="JavascriptHome.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="JavascriptSyntax.aspx">Next Chapter » </a></div>
            </div>

            <br />

            <div class="runtext15">

            <h2 class="subheading">Javascript Tutorial - <span class="style_h1">Introduction </span></h2>
            <br />

            Javascript makes the html from static to dynamic by interacting with the user, changing the content of html 
            and by special effects. Becoming more user friendly interface.
            <br /><br />
            
            Javascript provides a way to validate the data before sending it to the server. By doing this it saves the web server
            from unnecessary load. If it happens Javascript is not there in the html page were data has to be sent to the server,  
            it would take many round trips to server before the data is accepted by the server. 
            <br /><br />

            If Javascript is used, all the validation happens in the web browser itself, need not wait for the server to validate the data.
            <br /><br />

            An Javascript Example is shown below in an text editor. Edit and click the "Execute Javascript" button
            to view the changes.  
            <br /><br />
                      
            <h2 class="subheading"><b>Javascript - Writing to the HTML Output.</b></h2> 

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtJavascriptCode" TextMode="MultiLine" class="jssmallinput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="jssmalloutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnSubmit" runat="server" CssClass="leftheader" Text="Execute Javascript" 
                onclick="btnSubmit_Click" />

            <br /><br />


            <h2 class="subheading"><b>Javascript - reacting to events.</b></h2> 
            <br />

            Here the Javascript example handles the click event of the button and adds text to HTML element.
            <br /><br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtJavaScriptEvent1" TextMode="MultiLine" class="jsbiginput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe1" class="jsbigoutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnJavascriptEvents1" runat="server" CssClass="leftheader" Text="Execute Javascript" 
                onclick="btnJavascriptEvents1_Click" />

            <br /><br />

            <h2 class="subheading"><b>Javascript - reacting to events.</b></h2> 
            <br />

            Here the Javascript example shows the usage of onmouseover and onmouseout events.
            <br /><br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtJavaScriptEvent2" TextMode="MultiLine" class="jsbiginput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe2" class="jsbigoutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnJavascriptEvents2" runat="server" CssClass="leftheader" Text="Execute Javascript" 
                onclick="btnJavascriptEvents2_Click" />

            <br /><br />

            <h2 class="subheading"><b>Javascript - Changing HTML style.</b></h2> 
            <br />

            Here the Javascript example shows manipulation HTML style.
            <br /><br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtJavascriptStyle" TextMode="MultiLine" class="jsbiginput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe3" class="jsbigoutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="Button1" runat="server" CssClass="leftheader" Text="Execute Javascript" 
                onclick="btnJavascriptStyle_Click" />

            <br /><br />

            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="JavascriptHome.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="JavascriptSyntax.aspx">Next Chapter » </a></div>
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
