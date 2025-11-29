<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="JavascriptFunctions.aspx.cs" Inherits="Funda_Javascript_JavascriptFunctions" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsJavascriptFundaMenu objSQLFundasCommon = new clsJavascriptFundaMenu();
        Response.Write(objSQLFundasCommon.JavascriptMetaTags());
    %>

    <title> Javascript Functions</title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css" />
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />


        <script type="text/javascript">

            function RefreshParent() {

                document.getElementById('HTMLIframe').src = 'JavascriptFunctionsEx1.html';
                document.getElementById('Iframe1').src = 'JavascriptFunctionsEx2.html';
                //document.getElementById('Iframe2').src = 'JavascriptIntroductionEx3.html';
                //document.getElementById('Iframe3').src = 'JavascriptIntroductionEx4.html';
            }

            function RefreshParent1(Path) {

                document.getElementById('HTMLIframe').src = Path;
                document.getElementById('Iframe1').src = 'JavascriptFunctionsEx2.html';
                //document.getElementById('Iframe2').src = 'JavascriptIntroductionEx3.html';
                //document.getElementById('Iframe3').src = 'JavascriptIntroductionEx4.html';
            }

            function RefreshParent2(Path) {

                document.getElementById('HTMLIframe').src = 'JavascriptFunctionsEx1.html';
                document.getElementById('Iframe1').src = Path;
                //document.getElementById('Iframe2').src = 'JavascriptIntroductionEx3.html';
                //document.getElementById('Iframe3').src = 'JavascriptIntroductionEx4.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_Javascript/JavascriptFunctions.aspx"));        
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

                Response.Write(objclsJavascriptFundaMenu.GetJavascriptTutorialLeftMenu("JavascriptFunctions.aspx"));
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
            <div class="Previous"><a class="topic" href="http://FundasMadeEasy.com/Default.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="JavascriptIntroduction.aspx">Next Chapter » </a></div>
            </div>

            <br />

            <div class="runtext15">

            <h2 class="subheading">Javascript Tutorial - <span class="style_h1">Functions</span></h2>
            <br />

            Usually when we write programme, there will be some portion of program that gets repeated. We can avoid repetition of the code 
            by using functions. This function can be called many times in the program. Making the program easy to read and maintain.
            <br /><br />

            <h2 class="subheading">Javascript Function Syntax</h2> 
            <br />

            To create a function need to use the Function Keyword followed by a name and parameters. Parameters can be as many as needed or
            empty with out any parameters. After the parameters use curly braces to write the actual Javascript statements.
            <br /><br />

            <div class="codehighlight">
                &lt;script type="text/javascript"&gt;
                <br /><br />
                function functionname(parameters)<br />
                {<br />
                  Javascript statements<br />
                }
                <br /><br />
                &lt;/script&gt;                
            </div>
            <br />

            An Javascript Example is shown below in an text editor. Edit and click the "Execute Javascript" button
            to view the changes.  <br /><br />
                      
            <h2 class="subheading">Javascript Function Example.</h2> 

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtJavascriptCode" TextMode="MultiLine" class="jsmediuminput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="jsmediumoutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnSubmit" runat="server" CssClass="leftheader" Text="Execute Javascript" 
                onclick="btnSubmit_Click" />

            <br /><br />

            An Javascript Example is shown below in an text editor. Edit and click the "Execute Javascript" button
            to view the changes.  <br /><br />
                      
            <h2 class="subheading">Javascript Function using Parameters Example.</h2> 

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtJavascriptFunction" TextMode="MultiLine" class="jsmediuminput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe1" class="jsmediumoutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnJavascriptFunction" runat="server" CssClass="leftheader" Text="Execute Javascript" 
                onclick="btnJavascriptFunction_Click" />

            <br /><br />            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="http://FundasMadeEasy.com/Default.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="JavascriptIntroduction.aspx">Next Chapter » </a></div>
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