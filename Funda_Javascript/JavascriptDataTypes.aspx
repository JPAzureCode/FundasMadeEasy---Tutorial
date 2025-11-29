<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="JavascriptDataTypes.aspx.cs" Inherits="Funda_Javascript_JavascriptDataTypes" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsJavascriptFundaMenu objSQLFundasCommon = new clsJavascriptFundaMenu();
        Response.Write(objSQLFundasCommon.JavascriptMetaTags());
    %>

    <title> Javascript Data Type </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css" />
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script type="text/javascript">

        function RefreshParent() {

            document.getElementById('HTMLIframe').src = 'JavascriptDataTypesEx1.html';
            document.getElementById('Iframe1').src = 'JavascriptDataTypesEx2.html';
            //document.getElementById('Iframe2').src = 'JavascriptIntroductionEx3.html';
            //document.getElementById('Iframe3').src = 'JavascriptIntroductionEx4.html';
        }

        function RefreshParent1(Path) {

            document.getElementById('HTMLIframe').src = Path;
            document.getElementById('Iframe1').src = 'JavascriptDataTypesEx2.html';
            //document.getElementById('Iframe2').src = 'JavascriptIntroductionEx3.html';
            //document.getElementById('Iframe3').src = 'JavascriptIntroductionEx4.html';
        }

        function RefreshParent2(Path) {

            document.getElementById('HTMLIframe').src = 'JavascriptDataTypesEx1.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_Javascript/JavascriptDataTypes.aspx"));        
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

                Response.Write(objclsJavascriptFundaMenu.GetJavascriptTutorialLeftMenu("JavascriptDataTypes.aspx"));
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
            <div class="Previous"><a class="topic" href="JavascriptVariables.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="JavascriptOperators.aspx">Next Chapter » </a></div>
            </div>
            <br />

            <div class="runtext15">

            <h2 class="subheading">Javascript Tutorial - <span class="style_h1">Data Type </span></h2>
            <br />

            In Javascript Data Type is determined by the data assigned to the variable. Below is shown an example of this behaviour.
            <br /><br />

            <div class="codehighlight">
                var xyz;<br />
                var xyz = "Joseph";<br />
                var xyz = 44;
            </div>
            <br />

            <h2 class="subheading">Javascript Strings.</h2> 
            <br />

            Below is shown the example of string variable. The variable can be assigned string using double quote or single quote.
            <br /><br />

            <div class="codehighlight">
                var name = "Mike";<br />
                var name = 'Joseph';<br />
            </div>
            <br />

            <h2 class="subheading">Javascript Numbers.</h2> 
            <br />

            Below is shown the example of number variable. The variable can be assigned number with or without decimal places.
            <br /><br />

            <div class="codehighlight">
                var num = 24;<br />
                var num = 24.55;<br />
            </div>
            <br />

             <h2 class="subheading">Javascript Boolean.</h2> 
            <br />

            Boolean can be true or false. This will be very usefull while writing programs with conditional testing.
            <br /><br />

            <div class="codehighlight">
                var bb = true;<br />
                var cc = false;<br />
            </div>
            <br />

             <h2 class="subheading">Javascript Boolean.</h2> 
            <br />

            Boolean can be true or false. This will be very usefull while writing programs with conditional testing.
            <br /><br />

            <div class="codehighlight">
                var bb = true;<br />
                var cc = false;<br />
            </div>
            <br />

             <h2 class="subheading">Javascript Arrays.</h2> 
            <br />

            Shown below is Examples of Arrays.
            <br /><br />

            <div class="codehighlight">
                var names=new Array();<br />
                names[0]="Jack";<br />
                names[1]="Adam";<br />
                names[2]="Sally";
            </div>

            <br />
            OR
            <br />
            <br />

            <div class="codehighlight">
                var names=new Array("Jack","Adam","Sally");
            </div>
            <br />

           An Javascript Example is shown below in an text editor. Edit and click the "Execute Javascript" button
            to view the changes.  <br /><br />
                      
            <h2 class="subheading">Simple Javascript Example.</h2> 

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

            <h2 class="subheading">Javascript Objects</h2>
            <br />

            Javascript object is defined as shown below.

            <div class="codehighlight">
                var Book = { "Subject: ASP.net", "Author: Jack Martin" };
            </div>
            <br />

            Below is shown a small Javascript program using the object.
            <br /><br />

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtJavascriptObject" TextMode="MultiLine" class="jsmediuminput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe1" class="jsmediumoutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="BtnJavascriptObject" runat="server" CssClass="leftheader" Text="Execute Javascript" 
                onclick="BtnJavascriptObject_Click" />

            <br /><br />
            <br />

            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="JavascriptVariables.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="JavascriptOperators.aspx">Next Chapter » </a></div>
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