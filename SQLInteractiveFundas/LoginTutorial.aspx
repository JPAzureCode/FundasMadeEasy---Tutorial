<%@ Page Language="C#" AutoEventWireup="true" CodeFile="LoginTutorial.aspx.cs" Inherits="LoginTutorial" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> Interactive SQL LOGIN</title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

            <script type="text/javascript" language="javascript">
                function CheckEmail(str) {//123123
                    var xmlhttp;
                    if (str == "") {
                        //document.getElementById("txtUserName").innerHTML = "";
                        return;
                    }
                    if (window.XMLHttpRequest) {// code for IE7+, Firefox, Chrome, Opera, Safari
                        xmlhttp = new XMLHttpRequest();
                    }
                    else {// code for IE6, IE5
                        xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
                    }
                    xmlhttp.onreadystatechange = function () {
                        if (xmlhttp.readyState == 4 && xmlhttp.status == 200) {
                            //document.getElementById("txtUserName").innerHTML = xmlhttp.responseText;
                            //document.getElementById("txtUserName").value = xmlhttp.responseText;
                            //document.form1.txtUserName.value = xmlhttp.responseText;
                            document.getElementById("div1").innerHTML = xmlhttp.responseText;
                        }
                    }
                    xmlhttp.open("GET", "AjaxCheckEmail.aspx?mail=" + str, true);
                    xmlhttp.send();
                }

        </script>

        <script type="text/javascript" language="javascript">
            function ActivateDefaultKey() {
                
                if (window.keyCode == 13) {
                    //alert('ok');
                    document.getElementById('bthLogin').click();
                }
            }

            function DisableDefaultKey() {
                
                if (window.event.keyCode == 13) {
                    //alert('ok ok');
                    event.returnValue = false;
                    event.cancel = true;
                }
            }
         </script>

</head>
<!-- body -->
 
<body style="position: relative; min-height: 100%; top: 0px;">

<form id="form1" runat="server" defaultbutton="btnDisableEnter">

<div id="top">
	<%
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/LoginTutorial.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
		<!-- Ads -->
		<%
		    //Top Middle Row 3 AD's    
            Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		%>

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
<%--            <h2 class="left"><font size="4"><b><span class="leftheader">Interactive </span> SQL</font></b></h2>
            <a target="_top" href="SQLExampleInsert.aspx"><div class="demolinkshighligted">Insert SQL Demo</div> </a>
            <a target="_top" href="SQLExampleUpdate.aspx"><div class="demolinksleftdiv">Update SQL Demo</div> </a>
            <a target="_top" href="SQLExampleSelect.aspx"><div class="demolinksleftdiv">Select SQL Demo</div> </a>
            <a target="_top" href="SQLExampleDelete.aspx"><div class="demolinksleftdiv">Delete SQL Demo</div> </a>

            <br />
            <a target="_top" href="SQLInteractiveFundas/LoginTutorial.aspx"><div class="demolinksleftdiv">Programmer Level <br />SQL Demo</div> </a><br>
--%>

            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("LoginTutorial.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("LoginTutorial.aspx"));
            %>
		</div>

		<div id="main">			
         <h1 class="mainheading">Learn From <span class="style_h1"> - Interactive SQL</span></h1><br />
            <!-- Error message from other pages -->

            

			<hr>
			<div class="topic">
            <div class="Previous"><a class="topic" href="SQLExampleDelete.aspx">Delete SQL « Previous Chapter</a></div>
            <%--<div class="movenext"><a class="topic" href="SQLExampleUpdate.aspx">Next Chapter » Update SQL</a></div>--%>
            </div>

                <br />
                    <div>               
                
                <center>  <!-- #0033CC -->
                <div  style="font-family: Candara; font-size: large; font-weight: bold; font-style: normal; color: #1B3A4F; ">
                    Interactive SQL Tutorial</div>
                </center>
               
                <br />
                <center>
                <asp:Label ID="lblErrorMsg" runat="server" Text="" ForeColor="#CC3300" Font-Bold="True"></asp:Label>
                </center>
                <br />
                    <table border="0" width="100%" cellpadding="5">
                        <tr>
                            <td width="60%"><!-- Register User -->
                            <div class="runtext15">
                       
                                <h2>Register</h2>
                                <br />
                                 <table width="100%" border="0" cellspacing="0" cellpadding="5" >
        

                                <tr>
                                <td align="left" width="25%"><asp:Label ID="lblFName" Text="First Name" runat="server" class="runtext15" ></asp:Label> </td>
                                <td align="left" width="75%"><asp:TextBox ID="txtFirstName" runat="server" MaxLength="70" Class="inputbox" Width="230px"></asp:TextBox>  
                                    <span id="spanerrdepart" runat="server"><b>*</b></span></td></tr>

                                <tr>
                                <td align="left" ><asp:Label ID="lblLName" Text="Last Name" runat="server" class="runtext15"></asp:Label> </td>
                                <td align="left"><asp:TextBox ID="txtLastName" runat="server" MaxLength="50" class="inputbox" Width="230px"></asp:TextBox>  
                                    <span id="Span1" runat="server"  ><b>*</b></span></td></tr>

                                <tr>
                                <td align="left" valign="top"><asp:Label ID="lblEmailID" Text="Email ID" runat="server" class="runtext15"></asp:Label> </td>
                                <td align="left" valign="top"><asp:TextBox ID="txtEmailID" runat="server" MaxLength="100" class="inputbox" Width="230px" 
                                             onblur="if(this.value=='')document.getElementById('div1').innerHTML='';CheckEmail(this.value);"></asp:TextBox>
                                <span id="Span3" runat="server"  ><b>*</b></span>
                                <div style="font-weight: bold; font-size: x-small; color: #FF0000;" id="div1" name="div1"></div>  
                                    </td></tr>

                                <tr>
                                <td align="left" ><asp:Label ID="lblPassword" Text="Password" runat="server" class="runtext15"></asp:Label> </td>
                                <td align="left" ><asp:TextBox ID="txtPassword2" runat="server" MaxLength="100"  Width="230px" Class="inputbox" TextMode="Password"></asp:TextBox>  
                                    <span id="Span4" runat="server"  ><b>*</b></span></td></tr>

                                <tr>
                                <td align="left" ><asp:Label ID="lblConfirmPassword" Text="Confirm Password" runat="server" class="runtext15"></asp:Label> </td>
                                <td align="left" ><asp:TextBox ID="txtConfirmPassword" runat="server" MaxLength="100"  Width="230px" Class="inputbox" TextMode="Password"></asp:TextBox>  
                                    <span id="Span2" runat="server" ><b>*</b></span></td></tr>

                                <%--<tr>
                                <td align="left" ><asp:Label ID="lblAge" Text="Age" runat="server" class="runtext15"></asp:Label> </td>
                                <td align="left" ><asp:TextBox ID="txtAge" runat="server" MaxLength="100"  Width="230px" Class="inputbox"></asp:TextBox>  
                                    </td>
                                </tr>

                                <tr>
                                <td align="left" ><asp:Label ID="lblSex" Text="Sex" runat="server" class="runtext15"></asp:Label> </td>
                                <td align="left" >
                                    <asp:DropDownList ID="ddlSex" runat="server">
                                    <asp:ListItem Text="Select" Value="S"></asp:ListItem>
                                    <asp:ListItem Text="Male" Value="M"></asp:ListItem>
                                    <asp:ListItem Text="Female" Value="F"></asp:ListItem>
                                    </asp:DropDownList>     
                                    </td></tr>

                                <tr>--%>
                                <td align="left" ><asp:Label ID="lblCity" Text="City" runat="server" class="runtext15"></asp:Label> </td>
                                <td align="left" ><asp:TextBox ID="txtCity" runat="server" MaxLength="100" Class="inputbox" Width="230px" ></asp:TextBox>

                                <span id="Span5" runat="server"><b>*</b></span>
                                        </td>
                                </tr>

                                <tr>
                                <td align="left" ><asp:Label ID="lblCountry" Text="Country" runat="server" class="runtext15"></asp:Label> </td>
                                <td align="left" >                
                                <asp:DropDownList ID="ddlCountry" runat="server" class="inputbox"></asp:DropDownList>
                                <span id="Span6" runat="server"><b>*</b></span>
                                </td>
                                </tr>
                                <tr>
                                    <td>&nbsp;</td>
                                    <td>
                                        <asp:Button ID="Button1" runat="server" Text="Submit" 
                                            onclick="btnSubmit_Click" /></td>
                                </tr>

                                </table> 
        
                            </div>
                            </td>

                            <td width="40%" valign="middle"><!-- Interacive SQL Login -->                         
                            <br /><br />
                            <table width="100%" border="0" align="center" cellpadding="20" cellspacing="1" bgcolor="#CCCCCC">
                                  <tr> 
                                    <td align="center" bgcolor="#F7F7F7">
                                    <table width="96%" border="0" cellpadding="3" cellspacing="0" bgcolor="#F7F7F7">
                                        <tr> 
                                            <td class="runtext15">Login ID</td>
                                            <td>
                                                <asp:TextBox ID="txtLoginID" runat="server" MaxLength="50" class="runtextLogin"></asp:TextBox>
                      
                                            </td>
                                        </tr>
                                        <tr> 
                                            <td class="runtext15">Password</td>
                                            <td>
                                                <asp:TextBox ID="txtPassword" runat="server" MaxLength="15" class="runtextLogin" TextMode="Password"></asp:TextBox>
                                            </td>
                                        </tr>
                                        <tr> 
                                            <td>&nbsp;</td>
                                            <td>
                                                <asp:Button ID="bthLogin" runat="server"  Text="Login" 
                                                    onclick="btnLogin_Click" />

                                                <asp:Button ID="btnDisableEnter" runat="server" Text="" OnClientClick="return false;" style="display:none;"/>
                                            </td>
                                        </tr>
                                        <tr> 
                                            <td>&nbsp;</td>
                                            <td><a href="ForgotPassword.aspx" class="runtext1">Forgot Password?</a></td>
                                        </tr>
                    
                                        <tr>
                                        <td colspan="2">If you are not member <font color="blue">Register</font> </td>
                                        </tr>
                                    </table>
                                    </td>
                                  </tr>
                                </table>
                                <table border="0">
                                    <tr>
                                        <td>&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td>&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td>&nbsp;</td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                    </table>
                        <br />
                        <br />
              
<%--                        <br />
                        <br />
                        <table>
                            <tr> 
                                <td height="28" align="center" background="images/bg-footer.gif" class="footer">Copyright 
                                         &copy; 2013 www.FundasMadeEasy.com, All rights reserved. </td>
                            </tr> 
                        </table>--%>
                </div>
                <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="SQLExampleDelete.aspx">Delete SQL « Previous Chapter</a></div>
            <%--<div class="movenext"><a class="topic" href="SQLExampleUpdate.aspx">Next Chapter » Update SQL</a></div>--%>

            </div>
			<!-- SmallPS -->
			<!--
			<div id="div-gpt-ad-1343810007679-4" style="width:720px;margin-left:auto;margin-right:auto;">
			</div> -->

        <%
		    //Bottom Middle 2 AD's    
            Response.Write(objSQLLeftMenu.BottomMiddle2ADs());
		%>			
		</div> <!-- Closing Div for main -->
		
		<div id="rightTutLinks">
        <%
            Response.Write(objSQLLeftMenu.RightMost3Boxes("LearnerID"));
        %>
		
        <%
            Response.Write(objSQLLeftMenu.MiddleWideSkyAD());
        %>

		</div>
		<div style="clear:both;"></div>
		<hr />
		<div id="footer">
			<br>
                
			<%
                Response.Write(objSQLFundasCommon.FundaFooterCode());
		    %>			
            
			<%
                //clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
                Response.Write(objSQLFundasCommon.FooterTextCode());
                objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null; 	    
		     %>							
		</div> 
	</div>
</div>

</form>
</body>
</html>