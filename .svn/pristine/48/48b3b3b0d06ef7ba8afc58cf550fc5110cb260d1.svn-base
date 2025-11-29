<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLHome.aspx.cs" Inherits="Funda_HTML_HTMLHome" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Tutorial - Home </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css" />
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript">

        function RefreshParent(Path) {

            if(Path != '')
                document.getElementById('HTMLIframe').src = Path;
            else
                document.getElementById('HTMLIframe').src = 'HTMLHomeExample1.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLHome.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLHome.aspx"));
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
            <div class="Previous"><a class="topic" href="http://FundasMadeEasy.com/Default.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLIntroduction.aspx">Next Chapter » </a></div>
            </div>

            <br />

            <div class="runtext15">

            <h2 class="subheading">HTML Tutorial</h2>
            <br />

            HTML or Hypertext Markup Language, is the most widely used language on Web.<br /><br />
            <%--Technically, HTML is not a programming language, but rather a markup language.<br /><br />--%>
            This tutorial gives a complete understanding on HTML.<br /><br />
            Learning HTML is made simple and easy. 
            By using more than 100 Examples, that you can edit and test yourself.<br /><br />

            An HTML Example is shown below in an text editor. Edit and click the "Execute HTML" button
            to view the changes.  <br /><br />
                      
            <h2 class="subheading"><b>Simple HTML Example.</b></h2> 

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlCode" TextMode="MultiLine" class="biginput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="biginput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnSubmit" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnSubmit_Click" />

            <br /><br />
            The above HTML Example can be saved into a file with html extension(example Test1.html) and viewed in any internet browser. 
            This will be your first HTML experience.<br /><br />

            If you are wondering how to put the example into an file with extention html. <br />
            <ul>
                <li>You have to open an Notepad editor available in any Windows Operating System.</li>
                <li>Type or Copy the HTML script shown above.</li>
                <li>Save the file, while saving instead of .txt change it to .html</li>
                <li>Now browse to the location you have saved the file using the Windows Explorer. </li>
                <l1>Double click the file, it will openup in an internet browser installed.</l1>
            </ul> 
             
            <br /><br />

            </div>  <!-- closing runtext15 -->

            <div class="topic"> 
            <div class="Previous"><a class="topic" href="http://FundasMadeEasy.com/Default.aspx">« Previous Chapter</a></div> 
            <div class="movenext"><a class="topic" href="HTMLIntroduction.aspx">Next Chapter » </a></div>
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