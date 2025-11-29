<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLTableTag.aspx.cs" Inherits="Funda_HTML_HTMLTableTag" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Table Tag </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript">

        function RefreshParent() {

            document.getElementById('HTMLIframe').src = 'HTMLTableTagExample1.html';
            document.getElementById('Iframe1').src = 'HTMLTableTagExample2.html';
            document.getElementById('Iframe2').src = 'HTMLTableTagExample3.html';
            document.getElementById('Iframe3').src = 'HTMLTableTagExample4.html';
       }

        function RefreshParent1(Path) {

            document.getElementById('HTMLIframe').src = Path;
            document.getElementById('Iframe1').src = 'HTMLTableTagExample2.html';
            document.getElementById('Iframe2').src = 'HTMLTableTagExample3.html';
            document.getElementById('Iframe3').src = 'HTMLTableTagExample4.html';
        }

        function RefreshParent2(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLTableTagExample1.html';
            document.getElementById('Iframe1').src = Path;
            document.getElementById('Iframe2').src = 'HTMLTableTagExample3.html';
            document.getElementById('Iframe3').src = 'HTMLTableTagExample4.html';
        }

        function RefreshParent3(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLTableTagExample1.html';
            document.getElementById('Iframe1').src = 'HTMLTableTagExample2.html';
            document.getElementById('Iframe2').src = Path;
            document.getElementById('Iframe3').src = 'HTMLTableTagExample4.html';
        }

        function RefreshParent4(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLTableTagExample1.html';
            document.getElementById('Iframe1').src = 'HTMLTableTagExample2.html';
            document.getElementById('Iframe2').src = 'HTMLTableTagExample3.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLTableTag.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLTableTag.aspx"));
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
            <div class="Previous"><a class="topic" href="HTMLAnchorTag.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLLists.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Table Tag </span></h2>

            <br />
            <div class="runtext15">

            The &lt;table&gt; Tag is used to arrange the HTML elements in the way desired. Usually all the web developers use this to arrange HTML elements.
            <br /><br />

            The Example shown below uses the &lt;table&gt; Tag, to show data in Rows and columns.
            <br /><br />

            <b>HTML Example for &lt;table&gt; Tag</b>
            
            <br /><br />
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlTableTag" TextMode="MultiLine" class="vbiginput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="vbigoutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnHtmlTableTag" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnHtmlTableTag_Click" />
             
            <br /><br />
            
            The &lt;table&gt; Tag uses many other Tags as shown in the example above to put the data into Rows and columns.<br /><br />

            <b>Tags Usage Explained:</b>
            <ul type="square">
                <li>&lt;tr&gt; Tag  - denotes table row, used for creating new row</li>
                <li>border attribute - used for create border and cells of the table</li>
                <li>&lt;th&gt; Tag  - denotes table header, used for creating table header alone</li>
                <li>&lt;td&gt; Tag  - denotes table data, used for creating the table cells</li>
            </ul>
            
            <h2 class="subheading">HTML &lt;table&gt; Tag Colspan attribute</h2><br />

            The Example shown below uses the Colspan attribute to merge together two or more columns.
            <br /><br />
            
            <b>HTML Example for Colspan attribute:</b>
            
            <br />

            In the tables third Row columns "Product" and "Price" are merged using the colspan attribute.
            
            <br /><br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlTableColspan" TextMode="MultiLine" class="vbiginput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe1" class="vbigoutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnHtmlTableColspan" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnHtmlTableColspan_Click" />
                               

            <br /><br />

            <h2 class="subheading">HTML &lt;table&gt; Tag Rowspan attribute</h2><br />

            The Example shown below uses the Rowspan attribute to merge together two or more rows.
            <br /><br />
            
            <b>HTML Example for Rowspan attribute:</b>
            
            <br />

            The tables first column is merged using the Rowspan attribute.
            
            <br /><br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlTableRowspan" TextMode="MultiLine" class="vbiginput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe2" class="vbigoutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnHtmlTableRowspan" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnHtmlTableRowspan_Click" />
                               

            <br /><br />

            <h2 class="subheading">HTML &lt;table&gt; Tag with commonly used attributes</h2><br />

            The Example shown below uses the attributes that is used by web developers commonly.
            <br /><br />
            
            <b>HTML Example for &lt;table&gt; Tag attributes</b>
            
            <br /><br />
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlTableTagAttributes" TextMode="MultiLine" class="vbiginput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe3" class="vbigoutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnHtmlTableTagAttributes" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnHtmlTableTagAttributes_Click" />
            
            <br /><br />
            <b>Tags Usage Explained:</b>
            <ul type="square">
                <li>width attribute  - this is used in the table tag to increase the width. 
                    The same when used in the table cell, it increases the width of the cell</li>
                <li>align attribute - this is used in the table tag to align the table in the internet browser. The same when
                    used in the cell aligns the text in the cell</li>
            </ul>

            <br />

            <%--To Know about more HTML Tags reffer to <a href="#">Tags List</a>.<br /><br />--%>

            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLAnchorTag.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLLists.aspx">Next Chapter »</a></div>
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
