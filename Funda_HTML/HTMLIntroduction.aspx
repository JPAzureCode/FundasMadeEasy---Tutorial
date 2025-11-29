<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLIntroduction.aspx.cs" Inherits="Funda_HTML_HTMLIntroduction" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Introduction </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css" />
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

        <script language="javascript">

            function RefreshParent(Path) {

                if (Path != '')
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLIntroduction.aspx"));        
	%>
	
    <% 
        //Top Bar Immediately after the Top Banner
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

        <%-- Required piece of html related to Alignment --%>
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                clsHTMLFundasMenu objHTMLFUndasMenu = new clsHTMLFundasMenu();
                
                //Left Menu
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLIntroduction.aspx"));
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
		
            <%--<h1 class="mainheading">Learn From - <span class="style_h1"> HTML Tutorial</span></h1>--%>
            <!-- Error message from other pages -->

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLHome.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLBasics.aspx">Next Chapter »</a></div>
            </div>

            <br />
            
            <div class="runtext15">
            
            <h2 class="subheading"><b>HTML Tutorial - <span class="style_h1">HTML Introduction </span></b></h2> 

            <p>
            HTML stands for <b>H</b>yper <b>T</b>ext <b>M</b>arkup <b>L</b>anguage, it is an easy to use language to create webpages. It is most widely used in the world today.
            </p>
            <ul>
            <li>HTML is called markup language.</li>
            <li>HTML has lot of Tags, that are used to show the text in an webpage.</li>
            <l1>HTML Tags are used in a webpage in many combination and it works.</l1>
            <l1>HTML Tags usually have Starting Tag and Ending Tag. </l1>
            <li>Usually all the Internet Browsers showup the webpage, even if there are missing Ending Tags.</li>
            <l1>You need to choose from the different type of Tags for your purpose to create your webpages.</l1>
            </ul>
            <br />

            An HTML Example is shown below in an text editor. Edit and click the "Execute HTML" button
            to view the changes.  <br /><br />
               
            <h2 class="subheading"><b>HTML Example.</b></h2> 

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

            <h2 class="subheading"><b>Tags in HTML Example.</b></h2> 

            <ul>
            <li>The document type is denoted by DOCTYPE Tag.</li>
            <li>The &lt;html&gt;..&lt;/html&gt; Tags are used to start and end any webpage. </li>
            <li>The &lt;head&gt;..&lt;/head&gt; and &lt;body&gt;..&lt;/body&gt; Tags are used in between the html Tags.</li>
            <li>The &lt;title&gt;..&lt;/title&gt; Tags are present in the head Tag. To describe the title of the document.</li> 
            <li>The &lt;body&gt;..&lt;/body&gt; are the Tags that will contain all the different type of Tags that are available in HTML. 
            This is the place where all the content of the webpage is written.</li>
            </ul> 

            <br />

            There are many different HTML Tags that will be explained as we go ahead with the Tutorial. HTML Tags are the building blocks of any webpage.

            <br /><br />

            </div>  <!-- closing runtext15 -->

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLHome.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLBasics.aspx">Next Chapter »</a></div>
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