<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLLists.aspx.cs" Inherits="Funda_HTML_HTMLLists" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Lists </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript" type="text/javascript">

        function RefreshParent() {

            document.getElementById('HTMLIframe').src = 'HTMLListsExample1.html';
            document.getElementById('Iframe1').src = 'HTMLListsExample2.html';
            document.getElementById('Iframe2').src = 'HTMLListsExample3.html';
        }

        function RefreshParent1(Path) {

            document.getElementById('HTMLIframe').src = Path;
            document.getElementById('Iframe1').src = 'HTMLListsExample2.html';
            document.getElementById('Iframe2').src = 'HTMLListsExample3.html';
        }

        function RefreshParent2(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLListsExample1.html';
            document.getElementById('Iframe1').src = Path;
            document.getElementById('Iframe2').src = 'HTMLListsExample3.html';
        }

        function RefreshParent3(Path) {

            document.getElementById('HTMLIframe').src = 'HTMLListsExample1.html';
            document.getElementById('Iframe1').src = 'HTMLListsExample2.html';
            document.getElementById('Iframe2').src = Path;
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLLists.aspx"));        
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
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLLists.aspx"));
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
            <div class="Previous"><a class="topic" href="HTMLTableTag.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLIframe.aspx">Next Chapter »</a></div>
            </div>
            <br />
            
            <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Lists </span></h2>

            <br />
            <div class="runtext15">
    

            The Lists can be Unordered, Ordered and Description. Each of them is shown below with an example.
            <br /><br />

            <h2 class="subheading">HTML Unordered List</h2><br />

            This Unordered list usually lists a collection of items that is not having any sequence. Here the &lt;ul&gt; tag is used.<br /><br />
            
            <b>HTML Example for Unordered List</b>
            <br /><br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlUnorderedList" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>
                 
            <br />
            <asp:Button ID="btnHtmlUnorderedList" runat="server" CssClass="leftheader" Text="Execute HTML" 
                onclick="btnHtmlUnorderedList_Click" />
             
            <br /><br />
              
            <h2 class="subheading">HTML Ordered List</h2><br />

            This Ordered list a collection of items that is sequencially numbered. Here the &lt;ol&gt; tag is used.<br /><br />
            
            <b>HTML Example for Ordered List</b>
            <br /><br />
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlOrderedList" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe1" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnHtmlOrderedList" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnHtmlOrderedList_Click" />
             
            <br /><br />

            <h2 class="subheading">HTML Description List</h2><br />

            This is a definition lists, where each term in the list is breifly explained. Here the &lt;dl&gt; tag is used along 
            with &lt;dt&gt; and &lt;dd&gt; tags.
            <br /><br />
                        
            <b>HTML Example for Description List</b>
            <br /><br />
 
            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtHtmlDescList" TextMode="MultiLine" class="smallinput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe2" class="smalloutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnHtmlDescList" runat="server" CssClass="leftheader" Text="Execute HTML"
                onclick="btnHtmlDescList_Click" />
             
            <br /><br />

            <h2 class="subheading">Using the "type" attribute in Unordered List</h2><br />
            
            <b>When <span class="highligth">"type"</span> attribute is <span class="highligth">"square"</span></b>
            <table width="75%" border="1" cellpadding="0" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
                <tr>
                    <td width="50%" class="tablerows">

                    	&nbsp;&lt;ul type="square"&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Shirts&lt;/li&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Pants&lt;/li&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Tshirt&lt;/li&gt;<br />
                        &nbsp;&nbsp;&nbsp;    &lt;li&gt;Trousers&lt;/li&gt;<br />
	                    &nbsp;&lt;/ul&gt;<br />

                    </td>
                    <td width="50%" class="tablerows">

                    	<ul type="square">
		                    <li>Shirts</li>
		                    <li>Pants</li>
		                    <li>Tshirt</li>
                            <li>Trousers</li>
	                    </ul>
                    
                    </td>
                </tr>
            </table>
            <br /><br />

            <b>When <span class="highligth">"type"</span> attribute is <span class="highligth">"disc"</span></b>
            <table width="75%" border="1" cellpadding="0" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
                <tr>
                    <td width="50%" class="tablerows">

                    	&nbsp;&lt;ul type="disc"&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Shirts&lt;/li&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Pants&lt;/li&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Tshirt&lt;/li&gt;<br />
                        &nbsp;&nbsp;&nbsp;    &lt;li&gt;Trousers&lt;/li&gt;<br />
	                    &nbsp;&lt;/ul&gt;<br />

                    </td>
                    <td width="50%" class="tablerows">

                    	<ul type="disc">
		                    <li>Shirts</li>
		                    <li>Pants</li>
		                    <li>Tshirt</li>
                            <li>Trousers</li>
	                    </ul>
                    
                    </td>
                </tr>
            </table>
            <br /><br />

            <b>When <span class="highligth">"type"</span> attribute is <span class="highligth">"circle"</span></b>
            <table width="75%" border="1" cellpadding="0" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
                <tr>
                    <td width="50%" class="tablerows">

                    	&nbsp;&lt;ul type="circle"&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Shirts&lt;/li&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Pants&lt;/li&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Tshirt&lt;/li&gt;<br />
                        &nbsp;&nbsp;&nbsp;    &lt;li&gt;Trousers&lt;/li&gt;<br />
	                    &nbsp;&lt;/ul&gt;<br />

                    </td>
                    <td width="50%" class="tablerows">

                    	<ul type="circle">
		                    <li>Shirts</li>
		                    <li>Pants</li>
		                    <li>Tshirt</li>
                            <li>Trousers</li>
	                    </ul>
                    
                    </td>
                </tr>
            </table>
            <br /><br />

            <h2 class="subheading">Using the "type" attribute in Ordered List</h2><br />
            
            <b>When <span class="highligth">"type"</span> attribute is <span class="highligth">"i"</span></b>
            <table width="75%" border="1" cellpadding="0" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
                <tr>
                    <td width="50%" class="tablerows">

                    	&nbsp;&lt;ol type="i"&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Book&lt;/li&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Pen&lt;/li&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Pencil&lt;/li&gt;<br />
                        &nbsp;&nbsp;&nbsp;    &lt;li&gt;Rubber&lt;/li&gt;<br />
	                    &nbsp;&lt;/ol&gt;<br />

                    </td>
                    <td width="50%" class="tablerows">

                    	<ol type="i">
		                    <li>Book</li>
		                    <li>Pen</li>
		                    <li>Pencil</li>
                            <li>Rubber</li>
	                    </ol>
                    
                    </td>
                </tr>
            </table>
            <br /><br />

            <b>When <span class="highligth">"type"</span> attribute is <span class="highligth">"1"</span></b>
            <table width="75%" border="1" cellpadding="0" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
                <tr>
                    <td width="50%" class="tablerows">

                    	&nbsp;&lt;ol type="1"&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Book&lt;/li&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Pen&lt;/li&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Pencil&lt;/li&gt;<br />
                        &nbsp;&nbsp;&nbsp;    &lt;li&gt;Rubber&lt;/li&gt;<br />
	                    &nbsp;&lt;/ol&gt;<br />

                    </td>
                    <td width="50%" class="tablerows">

                    	<ol type="1">
		                    <li>Book</li>
		                    <li>Pen</li>
		                    <li>Pencil</li>
                            <li>Rubber</li>
	                    </ol>
                    
                    </td>
                </tr>
            </table>
            <br /><br />

            <b>When <span class="highligth">"type"</span> attribute is <span class="highligth">"a"</span></b>
            <table width="75%" border="1" cellpadding="0" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
                <tr>
                    <td width="50%" class="tablerows">

                    	&nbsp;&lt;ol type="a"&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Book&lt;/li&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Pen&lt;/li&gt;<br />
		                &nbsp;&nbsp;&nbsp;    &lt;li&gt;Pencil&lt;/li&gt;<br />
                        &nbsp;&nbsp;&nbsp;    &lt;li&gt;Rubber&lt;/li&gt;<br />
	                    &nbsp;&lt;/ol&gt;<br />

                    </td>
                    <td width="50%" class="tablerows">

                    	<ol type="a">
		                    <li>Book</li>
		                    <li>Pen</li>
		                    <li>Pencil</li>
                            <li>Rubber</li>
	                    </ol>
                    
                    </td>
                </tr>
            </table>
            <br /><br />


            <%--To Know about more HTML Tags reffer to <a href="#">Tags List</a>.<br /><br />--%>

            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLTableTag.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLIframe.aspx">Next Chapter »</a></div>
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
