<%@ Page Language="C#" AutoEventWireup="true" CodeFile="JavascriptSyntax.aspx.cs" Inherits="Funda_Javascript_JavascriptSyntax" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsJavascriptFundaMenu objSQLFundasCommon = new clsJavascriptFundaMenu();
        Response.Write(objSQLFundasCommon.JavascriptMetaTags());
    %>

    <title> Javascript Syntax </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css" />
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript">

        function RefreshParent(Path) {

            if (Path != '')
                document.getElementById('HTMLIframe').src = Path;
            else
                document.getElementById('HTMLIframe').src = 'JavascriptSyntaxExample1.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_Javascript/JavascriptSyntax.aspx"));        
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

                Response.Write(objclsJavascriptFundaMenu.GetJavascriptTutorialLeftMenu("JavascriptSyntax.aspx"));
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
            <div class="Previous"><a class="topic" href="JavascriptIntroduction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="JavascriptVariables.aspx">Next Chapter » </a></div>
            </div>
            <br />

            <div class="runtext15">

            <h2 class="subheading">Javascript Tutorial - <span class="style_h1">Syntax </span></h2>
            <br />

            Javascript statements are placed in between the &lt;script&gt; and &lt;/script&gt; HTML tags inside the webpage.
            <br /><br />

            Javascript &lt;script&gt; and &lt;/script&gt; HTML tags can be placed any where in the webpage, usually it is placed in the
            Head tag.
            <br /><br />

            An Javascript Example is shown below in an text editor. Edit and click the "Execute Javascript" button
            to view the changes.  <br /><br />
                      
            <h2 class="subheading"><b>Simple Javascript Example.</b></h2> 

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

            <h2 class="subheading">Important Points</h2>

            <ul type="square">
                <li>White space, tabs and new line all these can be used in between the script tag. 
                So, using this the Javascript program can be indented properly to make it easy to read.</li>
                <li>It is not mandatory to use semicolon, it can be used to write Javascript statemnts in one line, seperated by semicolon.</li>
                <li>Javascript is casesensitive, should be carefull while writing the function names and variables. </li>
            </ul>

            <br /><br />

            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="JavascriptIntroduction.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="JavascriptVariables.aspx">Next Chapter » </a></div>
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