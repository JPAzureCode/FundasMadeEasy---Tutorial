<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="JavascriptOperators.aspx.cs" Inherits="Funda_Javascript_JavascriptOperators" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsJavascriptFundaMenu objSQLFundasCommon = new clsJavascriptFundaMenu();
        Response.Write(objSQLFundasCommon.JavascriptMetaTags());
    %>

    <title> Javascript Operators</title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css" />
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script type="text/javascript">

        function RefreshParent() {

            document.getElementById('HTMLIframe').src = 'JavascriptOperatorsEx1.html';
            document.getElementById('Iframe1').src = 'JavascriptOperatorsEx2.html';
            //document.getElementById('Iframe2').src = 'JavascriptIntroductionEx3.html';
            //document.getElementById('Iframe3').src = 'JavascriptIntroductionEx4.html';
        }

        function RefreshParent1(Path) {

            document.getElementById('HTMLIframe').src = Path;
            document.getElementById('Iframe1').src = 'JavascriptOperatorsEx2.html';
            //document.getElementById('Iframe2').src = 'JavascriptIntroductionEx3.html';
            //document.getElementById('Iframe3').src = 'JavascriptIntroductionEx4.html';
        }

        function RefreshParent2(Path) {

            document.getElementById('HTMLIframe').src = 'JavascriptOperatorsEx1.html';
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_Javascript/JavascriptOperators.aspx"));        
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

                Response.Write(objclsJavascriptFundaMenu.GetJavascriptTutorialLeftMenu("JavascriptOperators.aspx"));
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
            <div class="Previous"><a class="topic" href="JavascriptDataTypes.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="JavascriptComments.aspx">Next Chapter » </a></div>
            </div>
            <br />

            <div class="runtext15">

            <h2 class="subheading">Javascript Tutorial - <span class="style_h1">Operators</span></h2>
            <br />

            <div class="codehighlight">
                x = 3 + 2;
            </div>
            <br />

            In the Javascript example shown above the variable x is assigned a value using the + Arithmetic Operator. Here the + and = are operators.
            <br /><br />
              
            An Javascript Example is shown below in an text editor. Edit and click the "Execute Javascript" button
            to view the changes.  <br /><br />
                      
            <h2 class="subheading">Javascript Arithmetic Example.</h2> 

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

            <h2 class="subheading">Arithmatic Operators</h2>

            <p>Variable C has 10 and variable D has 8 </p>

            <table border="1" width="75%" cellpadding="5" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
            <tr>
            <th class="tableheader" width="10%">Operator</th>
            <th class="tableheader" width="45%">Description</th>
            <th class="tableheader" width="45%">Example</th>
            </tr>
            <tr>
            <td class="tablerows">+</td><td class="tablerows">Addition</td><td class="tablerows"> C + D will give 18</td>
            </tr>
            <tr>
            <td  class="tablerows">-</td><td  class="tablerows">Subtraction</td><td  class="tablerows"> C - D will give 2</td>
            </tr>
            <tr>
            <td  class="tablerows">*</td><td  class="tablerows">Multiplication</td><td  class="tablerows"> C * D will give 80</td>
            </tr>
            <tr>
            <td  class="tablerows">/</td><td  class="tablerows">Division</td><td  class="tablerows"> D / C will give 0.8</td>
            </tr>
            <tr>
            <td  class="tablerows">%</td><td  class="tablerows">Modulus Operator</td><td  class="tablerows"> C % D will give 2</td>
            </tr>
            <tr>
            <td  class="tablerows">++</td><td  class="tablerows">Increment operator</td><td  class="tablerows"> C++ will give 11</td>
            </tr>
            <tr>
            <td  class="tablerows">--</td><td  class="tablerows">Decrement operator</td><td  class="tablerows"> C-- will give 9</td>
            </tr>
            </table>
            <br /><br />

            Note: The Addition operator works for both Numeric and Strings.
            <br /><br />

            <h2 class="subheading">Javascript String Example.</h2> 

            <table border="0" width="100%">
                <tr>
                    <td width="50%" class="leftheader"><b>Source:</b></td>
                    <td width="50%" class="leftheader"><b>Result:</b></td>
                </tr>
                <tr>
                    <td><asp:TextBox runat="server" ID="txtJavascriptString" TextMode="MultiLine" class="jsbiginput" ></asp:TextBox></td>
                    <td><iframe  id="Iframe1" class="jsbigoutput"  ></iframe> </td>
                </tr>
            </table>

            <br />
            <asp:Button ID="btnJavascriptString" runat="server" CssClass="leftheader" Text="Execute Javascript" 
                onclick="btnJavascriptString_Click" />

            <br /><br />

            <h2 class="subheading">Comparison Operators</h2>
            
            <p>Variable C has 10 and variable D has 8 </p>

            <table border="1" class="src" width="100%" cellpadding="5" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
            <tr>
            <th class="tableheader" width="10%">Operator</th>
            <th class="tableheader" width="65%">Description</th>
            <th class="tableheader" width="25%">Example</th>
            </tr>
            <tr>
            <td class="tablerows">==</td>
            <td class="tablerows"> Checks if the two operands are equal, returns true if they are equal.</td>
            <td class="tablerows"> C == D is not true. </td>
            </tr>
            <tr>
            <td class="tablerows">!=</td>
            <td class="tablerows"> Checks if the value of two operands are not equal, returns true if they are not equal.</td>
            <td class="tablerows"> C != D is true. </td>
            </tr>
            <tr>
            <td class="tablerows">&gt;</td>
            <td class="tablerows"> Checks if the left  operand is greater than right operand, returns true if greater.</td>
            <td class="tablerows"> C &gt; D is true. </td>
            </tr>
            <tr>
            <td class="tablerows">&lt;</td>
            <td class="tablerows"> Checks if the left  operand is less than right operand, returns true if less.</td>
            <td class="tablerows"> C &lt; D is not true. </td>
            </tr>
            <tr>
            <td class="tablerows">&gt;=</td>
            <td class="tablerows"> Checks if the left  operand is greater than or equal to right operand, returns true if greater or equal.</td>
            <td class="tablerows"> C &gt;= D is true. </td>
            </tr>
            <tr>
            <td class="tablerows">&lt;=</td>
            <td class="tablerows"> Checks if the left  operand is less than or equal to right operand, returns true if less or equal.</td>
            <td class="tablerows"> C &lt;= D is not true. </td>
            </tr>
            </table>
            <br /><br />

            <h2 class="subheading">Logical Operators</h2>
            
            <p>Variable C has 10 and variable D has 8 </p>

            <table border="1" class="src" width="75%" cellpadding="5" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
            <tr>
            <th class="tableheader" width="10%">Operator</th>
            <th class="tableheader" width="45%">Description</th>
            <th class="tableheader" width="45%">Example</th>
            </tr>
            <tr>
            <td class="tablerows">&amp;&amp;</td>
            <td class="tablerows"> Logical AND  operator. </td>
            <td class="tablerows"> (C < 11 && D > 5) is true. </td>
            </tr>
            <tr>
            <td class="tablerows">||</td>
            <td class="tablerows">Logical OR Operator.  </td>
            <td class="tablerows"> (C >= 11 || D <= 8) is true.</td>
            </tr>
            <tr>
            <td class="tablerows">!</td>
            <td class="tablerows">Logical NOT Operator.  </td>
            <td class="tablerows"> !(C > D) is false. </td>
            </tr>
            </table>
            <br /><br />

            <h2 class="subheading">Assignment Operators</h2>

            <p>Variable C has 10 and variable D has 8 </p>
            
            <table border="1" class="src" width="100%" cellpadding="5" cellspacing="0">
            <tr>
            <th class="tableheader" width="10%">Operator</th>
            <th class="tableheader" width="25%">Example</th>
            <th class="tableheader" width="65%">Description</th>
            </tr>
            <tr>
            <td class="tablerows">=</td>
            <td class="tablerows"> B = C + D </td>
            <td class="tablerows">Assigns a value of (10 + 8), So B will have the value 18 </td>
            </tr>
            <tr>
            <td class="tablerows">+=</td>
            <td class="tablerows"> C += D </td>
            <td class="tablerows">It is equivalent to C = C + D, So C will have the value 18</td>
            </tr>
            <tr>
            <td class="tablerows">-=</td>
            <td class="tablerows"> C -= D </td>
            <td class="tablerows">It is equivalent to C = C - D, So C will have the value 2</td>
            </tr>
            <tr>
            <td class="tablerows">*=</td>
            <td class="tablerows"> C *= D </td>
            <td class="tablerows">It is equivalent to C = C * D, So C will have the value 80</td>
            </tr>
            <tr>
            <td class="tablerows">/=</td>
            <td class="tablerows"> D /= C </td>
            <td class="tablerows">It is equivalent to D = D / C, So C will have the value 0.8</td>
            </tr>
            <tr>
            <td class="tablerows">%=</td>
            <td class="tablerows"> C %= D </td>
            <td class="tablerows">It is equivalent to C = C % D, So C will have the value 2</td>
            </tr>
            </table>
            <br /><br />

            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="JavascriptDataTypes.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="JavascriptComments.aspx">Next Chapter » </a></div>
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