<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="JavascriptVariables.aspx.cs" Inherits="Funda_Javascript_JavascriptVariables" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsJavascriptFundaMenu objSQLFundasCommon = new clsJavascriptFundaMenu();
        Response.Write(objSQLFundasCommon.JavascriptMetaTags());
    %>

    <title> Javascript Variables </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css" />
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript">

        function RefreshParent(Path) {

            if (Path != '')
                document.getElementById('HTMLIframe').src = Path;
            else
                document.getElementById('HTMLIframe').src = 'JavascriptVariablesExample1.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_Javascript/JavascriptVariables.aspx"));        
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

                Response.Write(objclsJavascriptFundaMenu.GetJavascriptTutorialLeftMenu("JavascriptVariables.aspx"));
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
            <div class="Previous"><a class="topic" href="JavascriptSyntax.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="JavascriptDataTypes.aspx">Next Chapter » </a></div>
            </div>
            <br />

            <div class="runtext15">

            <h2 class="subheading">Javascript Tutorial - <span class="style_h1">Variables </span></h2>
            <br />

            Variables can be called as containers of data. These variables can be assigned data and refer to the data using the variable name.
            <br /><br />

            Below Javascript sample code shows how a variable is declared and assigned a value. It is also possible the variable 
            is decalred and initialized immediately with value.
            <br /><br />

            <div class="codehighlight">
                var pen; <br />
                pen = "parker";<br /><br />

                var book = "English Dictionary";
            </div>
            <br />

            Javascript allows you to have three different types of data Number, Text and Boolean. Numbers can be integer values or floating point values.
            <br /><br />

            Below Javascript shows variables assigened data with different datatype, explaining the fact that the variables 
            data determines the datatype of the variable. 
            <br /><br />

            <div class="codehighlight">
                var name = "jack"; <br />
                var age = 27;<br />
                var weight = 69.5;<br />
                var bool = true;
            </div>
            <br />

            <h2 class="subheading"><b>Javascript Variable Manipulation.</b></h2> 
            <br />

            Shown below is an example for manipulating the data. Here two variables x and y are used, with values 5 and 4.
            <br /><br />

            An Javascript Example is shown below in an text editor. Edit and click the "Execute Javascript" button
            to view the changes.  
            <br /><br />
                      
            <%--<h2 class="subheading"><b>Simple Javascript Example.</b></h2> --%>

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtJavascriptCode" TextMode="MultiLine" class="jsbiginput" ></asp:TextBox></td>
                    <td><iframe  id="HTMLIframe" class="jsbigoutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnSubmit" runat="server" CssClass="leftheader" Text="Execute Javascript" 
                onclick="btnSubmit_Click" />

            <br /><br />

            The above example shows how arithmatic algebra can be used in Javascript.<br /><br />

            Note: Javascript is Casesensitive, a variable declared in lower case can not be accessed using its uppercase.
                    variable b and B are two different variables.<br /><br />


            <h2 class="subheading">Varibale declaration in Javascript</h2>
            <br />

            Javascript variable declaration can be done in one line as shown below.<br /><br />

            <div class="codehighlight">
                var x = 5, y = 4, z = 2;
            </div>
            <br />

            Javascript variable declaration can span multiple lines as shown below.<br /><br />

            <div class="codehighlight">
                var x = 5, <br />
                y = 4, <br />
                z = 2;
            </div>
            <br />

            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="JavascriptSyntax.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="JavascriptDataTypes.aspx">Next Chapter » </a></div>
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