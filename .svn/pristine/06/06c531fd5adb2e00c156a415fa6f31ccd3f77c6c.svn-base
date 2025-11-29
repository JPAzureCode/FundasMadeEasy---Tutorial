<%@ Page Language="C#" AutoEventWireup="true" CodeFile="RegisterUser.aspx.cs" Inherits="RegisterUser" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <meta name="google-site-verification" content="">
    <meta name="Keywords" content="HTML,CSS,JavaScript,jQuery,XML,AJAX,ASP.NET,W3C,tutorials,programming,learning,guide,primer,lessons,school,howto,reference,examples,source code,demos,color tables,Cascading Style Sheets,Active Server Pages,Programming,Development,Training">
    <meta name="Description" content="Free HTML CSS JavaScript DOM jQuery XML AJAX ASP .NET PHP SQL Tutorials, References, Examples for websites, web apps.. building."> 
    <meta name="publisher" content="Easy Solutions">
    <meta name="googlebot" content="ALL">
    <meta name="author" content="JP">
    <link rel="shortcut icon" href="http://www.fundasmadeeasy.com/favicon.ico" type="image/x-icon">
    <title> Welcome to Fundas Made Easy Portal, Tutorials, Information, jobs, Guide, Institute </title>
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

</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;">

<form id="form1" runat="server">

<div id="top">
	<div style="height:78px;">
		<div id="topLogo">
			<a id="top"></a>
			<a href="http://www.fundasmadeeasy.com/">
			<img src="javascript/logo2.jpg" style="border:0;margin-top:5px;" height="73" width="125"></a>
			<div style="clear:both;"></div> <br /><br />
		</div>
	</div>
	<div id="topbar" align="left">
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>	
    </div>
	<div id="page">
		<!-- Ads -->
		<!-- TopLeftRectangle -->
		<!-- Top Center Ads -->

		<%--<div id="Topboard">
			<div style="width:728px; height:90px;">
				<!-- <p><center> Ads here 2 </center></p> -->
				<div >
					<ins style="width: 728px; height: 90px; display: inline-table; position: relative; border: 0px none;">
					<ins style="width: 728px; height: 90px; display: block; position: relative; border: 0px none;">
					<iframe style="border: 0px none; position: absolute; top: 0px; left: 0px;" marginheight="0" marginwidth="0" name="google_ads_iframe_/16833175/MainLeaderboard_0" id="google_ads_iframe_/16833175/MainLeaderboard_0" frameborder="0" height="90" scrolling="no" width="728">
					</iframe>
					</ins>
					</ins>
				</div>

			</div>
		</div>--%>
				
		<!-- TopRight -->
			<!--
		<div id="TopRightAD">
		</div> -->
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">

            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("RegisterUser.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("RegisterUser.aspx"));
            %>		

		</div>

		<div id="main">			
            <h1 class="mainheading">Learn From <span class="style_h1"> - Interactive SQL</span></h1><br />
            <!-- Error message from other pages -->

            
            <div class="topic">
                <div class="Previous"><a class="topic" href="#">« Previous Chapter</a></div>
                <div class="movenext"><a class="topic" href="SQLExampleUpdate.aspx">Next Chapter » Update SQL</a></div>
                </div>

                <h2 class="subheading">SQL Tutorial </h2>

                    <br />
                    <div class="runtext15">
                       <asp:Label ID="lblErrorMsg" runat="server" Text="" ForeColor="#CC3300" Font-Bold="True"></asp:Label>
                <h2>Register</h2>
                <br />
                 <table width="50%" border="0" cellspacing="0" cellpadding="5" >
        

                <tr>
                <td align="left" width="25%"><asp:Label ID="lblFName" Text="First Name" runat="server" class="runtext15" ></asp:Label> </td>
                <td align="left" width="75%"><asp:TextBox ID="txtFirstName" runat="server" MaxLength="70" Class="inputbox" Width="230px"></asp:TextBox>  
                    <span id="spanerrdepart" runat="server"><b>*</b></span></td></tr>

                <tr>
                <td align="left" ><asp:Label ID="lblLName" Text="Last Name" runat="server" class="runtext15"></asp:Label> </td>
                <td align="left"><asp:TextBox ID="txtLastName" runat="server" MaxLength="50" class="inputbox" Width="230px"></asp:TextBox>  
                    <span id="Span1" runat="server"  ><b>*</b></span></td></tr>

                <tr>
                <td align="left" ><asp:Label ID="lblEmailID" Text="Email ID" runat="server" class="runtext15"></asp:Label> </td>
                <td align="left" ><asp:TextBox ID="txtEmailID" runat="server" MaxLength="100" class="inputbox" Width="230px"  onblur="CheckEmail(this.value)"></asp:TextBox>
                <span id="Span3" runat="server"  ><b>*</b></span>
                <div style="font-weight: bold; font-size: x-small; color: #FF0000;" id="div1" name="div1"></div>  
                    </td></tr>

                <tr>
                <td align="left" ><asp:Label ID="lblPassword" Text="Password" runat="server" class="runtext15"></asp:Label> </td>
                <td align="left" ><asp:TextBox ID="txtPassword" runat="server" MaxLength="100"  Width="230px" Class="inputbox"></asp:TextBox>  
                    <span id="Span4" runat="server"  ><b>*</b></span></td></tr>

                <tr>
                <td align="left" ><asp:Label ID="lblConfirmPassword" Text="Confirm Password" runat="server" class="runtext15"></asp:Label> </td>
                <td align="left" ><asp:TextBox ID="txtConfirmPassword" runat="server" MaxLength="100"  Width="230px" Class="inputbox"></asp:TextBox>  
                    <span id="Span2" runat="server" ><b>*</b></span></td></tr>

                <tr>
                <td align="left" ><asp:Label ID="lblAge" Text="Age" runat="server" class="runtext15"></asp:Label> </td>
                <td align="left" ><asp:TextBox ID="txtAge" runat="server" MaxLength="100"  Width="230px" Class="inputbox"></asp:TextBox>  
                    </td></tr>

                <tr>
                <td align="left" ><asp:Label ID="lblSex" Text="Sex" runat="server" class="runtext15"></asp:Label> </td>
                <td align="left" >
                    <asp:DropDownList ID="ddlSex" runat="server">
                    <asp:ListItem Text="Select" Value="S"></asp:ListItem>
                    <asp:ListItem Text="Male" Value="M"></asp:ListItem>
                    <asp:ListItem Text="Female" Value="F"></asp:ListItem>
                    </asp:DropDownList>     
                    </td></tr>

                <tr>
                <td align="left" ><asp:Label ID="lblCity" Text="City" runat="server" class="runtext15"></asp:Label> </td>
                <td align="left" ><asp:TextBox ID="txtCity" runat="server" MaxLength="100" Class="inputbox" Width="230px" ></asp:TextBox>&nbsp;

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
        
                    <br />

                <div class="topic">
                <div class="Previous"><a class="topic" href="#">« Previous Chapter</a></div>
                <div class="movenext"><a class="topic" href="SQLExampleUpdate.aspx">Next Chapter » Update SQL</a></div>
                </div>


			<hr>
			
			<!-- SmallPS -->
			<!--
			<div id="div-gpt-ad-1343810007679-4" style="width:720px;margin-left:auto;margin-right:auto;">
			</div> -->
		</div>
		
		<div id="rightTutLinks">
            <div class="rightad">
				<h2>Interactive SQL</h2>
                <h2>Learn Programmer Level SQL for Free</h2>
                
				<a target="_blank" rel="nofollow" href="">LAY OUT</a>
				<a target="_blank" rel="nofollow" href="">CODE</a>
				<a target="_blank" rel="nofollow" href="">DATABASE</a>
				<a target="_blank" rel="nofollow" href="">USER INTERFACE</a>
				
				
			</div>
			<div class="rightad">
				<h2>PROGRAMMING</h2>
				<a target="_blank" rel="nofollow" href="">LAY OUT</a>
				<a target="_blank" rel="nofollow" href="">CODE</a>
				<a target="_blank" rel="nofollow" href="">DATABASE</a>
				<a target="_blank" rel="nofollow" href="">USER INTERFACE</a>
				
				
			</div>
			<div class="rightad">
				<h2>REFERENCE</h2>
				
				<a target="_blank" rel="nofollow" href="">ONLINE</a>
				
				<a target="_blank" rel="nofollow" href="">PDF</a>
				<a rel="nofollow" target="_blank" href="">BOOKS</a>
			</div>
			<div class="rightad">
				<h2>COMPUTER</h2>
				<a target="_top" href="">MONITOR</a>
				<a target="_top" href="">KEY BOARD</a>
				<a target="_top" href="">MOUSE</a>
			</div>
			<div style="padding-left:1px;">
				<!-- WideSkyScraper -->
				<div id="div-gpt-ad-1357306838470-0" class="wideSkyscraper">
				<!-- Horizontal Ads -->
				</div>
				</div>

		</div>
		<div style="clear:both;"></div>
		
		<div id="footer">
			<br>
			<div id="footerAbout">
				<a href="http://www.fundasmadeeasy.com/index.html" target="_top">HOME</a> |
				<a href="http://www.fundasmadeeasy.com/about/index.html" target="_top">ABOUT US</a> |
				<a href="http://www.fundasmadeeasy.com/about/about_advert.asp" target="_top" style="word-spacing:normal;">ADVERTISE WITH US</a>
			</div>
			<div id="footerText">           
			<%
                clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
                Response.Write(objSQLFundasCommon.FooterTextCode());
                objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null; 	    
		     %>
			</div>
		</div> 
	</div>
</div>

</form>
</body>
</html>