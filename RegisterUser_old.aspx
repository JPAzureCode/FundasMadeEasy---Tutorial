<%@ Page Language="C#" AutoEventWireup="true" CodeFile="RegisterUser_old.aspx.cs" Inherits="RegisterUser_old" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US"><head> 
<meta http-equiv="content-type" content="text/html; charset=windows-1252">
<meta http-equiv="refresh" content="60" />
<meta name="google-site-verification" content="">
<meta name="description" content="Free HTML CSS JavaScript DOM jQuery XML AJAX ASP .NET PHP SQL Tutorials, References, Examples for websites, web apps.. building."> 
<meta name="keywords" content="HTML,CSS,XML,JavaScript,DOM,jQuery,ASP.NET,PHP,SQL,Tutorial,Programming,Development,Training">
<meta name="publisher" content="Easy Solutions">
<meta name="googlebot" content="ALL">
<meta name="author" content="JP">
<link rel="shortcut icon" href="http://www.fundasmadeeasy.com/favicon.ico" type="image/x-icon">
<title> Welcome to Fundas Made Easy Portal, Guide, Tutorials, Information, jobs, Institute </title>
<!-- Main -->
<link rel="stylesheet" type="text/css" href="javascript/mainstyle.css">
<link href="~/Styles/Site.css" rel="stylesheet" type="text/css" />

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
<!-- body -->
<body style="position: relative; min-height: 100%; top: 0px;">

    <form id="form1" runat="server">

<div id="top">
	<div style="height:78px;">
		<div id="topLogo">
			<a id="top"></a>
			<a href="http://www.fundasmadeeasy.com/">
			<img src="javascript/logo2.jpg" style="border:0;margin-top:5px;" height="73" width="125"></a>
			<div style="clear:both;"></div>
		</div>
	</div>
	<div id="topnav">
		<div id="topnavTut">
			<a class="topnav" href="http://www.fundasmadeeasy.com/index.html" target="_top">HOME </a>
			<a class="topnav" href="index.html" target="_top">HTML </a>
			<a class="topnav" href="http://www.fundasmadeeasy.com/css/index.html" target="_top">CSS </a>
			<a class="topnav" href="http://www.fundasmadeeasy.com/js/index.html" target="_top">JAVASCRIPT </a>
			<a class="topnav" href="http://www.fundasmadeeasy.com/jquery/index.html" target="_top">JQUERY </a>	
			<a class="topnav" href="http://www.fundasmadeeasy.com/xml/index.html" target="_top">XML </a>
			<a class="topnav" href="http://www.fundasmadeeasy.com/aspnet/index.html" target="_top">ASP.NET </a>
			<a class="topnav" href="http://www.fundasmadeeasy.com/php/index.html" target="_top">PHP </a>
			<a class="topnav" href="http://www.fundasmadeeasy.com/sql/index.html" target="_top">SQL </a>	
			<a class="topnav" href="http://www.fundasmadeeasy.com/sitemap/index.html" target="_top">MORE...</a>
		</div>
		<div id="topnavAbout">
			<a class="topnav" href="http://www.fundasmadeeasy.com/about/index.html" target="_top">ABOUT US</a> |	
			<a class="topnav" href="http://www.fundasmadeeasy.com/forum/index.html" target="_blank">CONTACT US</a>
		</div>
	</div>
	<div id="page">
		<!-- Ads -->
		<!-- TopLeftRectangle -->
		<!-- Top Center Ads -->
		<div id="mainLeaderboard">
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
		</div>
				
		<!-- TopRight -->
			<!--
		<div id="topRight">
		</div> -->
		<div style="clear:both;"></div>
		
		<div id="leftcolumn">
<h2 class="left"><span class="leftheader">HTML</span> Tutorial</h2>
<a target="_top" href="htmlpage.html">HTML Page</a>
<a target="_top" href="htmltags.html">HTML Tags</a>
<br>
<h2 class="left"><span class="leftheader">WP Tutorial</span></h2>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_intro.asp">WebPages Intro</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_razor.asp">WebPages Razor</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_layout.asp">WebPages Layout</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_folders.asp">WebPages Folders</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_global.asp">WebPages Global</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_forms.asp">WebPages Forms</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_objects.asp">WebPages Objects</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_files.asp">WebPages Files</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_helpers.asp">WebPages Helpers</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_webgrid.asp">WebPages WebGrid</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_chart.asp">WebPages Charts</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_email.asp">WebPages Email</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_php.asp">WebPages PHP</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_publish.asp">WebPages Publish</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_examples.asp" style="font-weight:bold;">WebPages Examples</a>
<br>
<h2 class="left"><span class="leftheader">WP References</span></h2>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_ref_classes.asp">WebPages Classes</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_ref_websecurity.asp">WebPages Security</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_ref_database.asp">WebPages Database</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_ref_webmail.asp">WebPages WebMail</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/webpages_ref_helpers.asp">WebPages Helpers</a>
<br>
<h2 class="left"><span class="leftheader">ASP.NET Razor</span></h2>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/razor_intro.asp">Razor Intro</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/razor_syntax.asp">Razor Syntax</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/razor_cs_variables.asp">Razor C# Variables</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/razor_cs_loops.asp">Razor C# Loops</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/razor_cs_logic.asp">Razor C# Logic</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/razor_vb_variables.asp">Razor VB Variables</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/razor_vb_loops.asp">Razor VB Loops</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/razor_vb_logic.asp">Razor VB Logic</a>
<br>
<h2 class="left"><span class="leftheader">ASP.NET MVC</span></h2>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/mvc_intro.asp">MVC Intro</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/mvc_app.asp">MVC Application</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/mvc_folders.asp">MVC Folders</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/mvc_layout.asp">MVC Layout</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/mvc_controllers.asp">MVC Controllers</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/mvc_views.asp">MVC Views</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/mvc_database.asp">MVC Database</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/mvc_models.asp">MVC Models</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/mvc_security.asp">MVC Security</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/mvc_htmlhelpers.asp">MVC HTML Helpers</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/mvc_publish.asp">MVC Publish</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/mvc_reference.asp">MVC Reference</a>
<br>
<h2 class="left"><span class="leftheader">WF Tutorials</span></h2>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_intro.asp">WebForms Intro</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_pages.asp">WebForms Pages</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_controls.asp">WebForms Controls</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_events.asp">WebForms Events</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_forms.asp">WebForms Forms</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_viewstate.asp">WebForms ViewState</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_textbox.asp">WebForms TextBox</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_button.asp">WebForms Button</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_databinding.asp">WebForms Data Binding</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_arraylist.asp">WebForms ArrayList</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_hashtable.asp">WebForms Hashtable</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_sortedlist.asp">WebForms SortedList</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_xml.asp">WebForms XML Files</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_repeater.asp">WebForms Repeater</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_datalist.asp">WebForms DataList</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_dbconnection.asp">WebForms DbConnection</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_masterpages.asp">WebForms Master Pages</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_navigation.asp">WebForms Navigation</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_examples.asp">WebForms Examples</a>
<br>
<h2 class="left"><span class="leftheader">WF References</span></h2>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_refhtmlcontrols.asp">WebForms HTML</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_refwebcontrols.asp">WebForms Controls</a>
<a target="_top" href="http://www.fundasmadeeasy.com/aspnet/aspnet_refvalidationcontrols.asp">WebForms Validation</a>

		</div>
		<div id="main">
			
<h1>Create Web Pages <span class="style_h1"> - with HTML</span></h1>
<div class="topic">
<div class="Previous"><a class="topic" href="index.html">« Previous</a></div>
<div class="movenext"><a class="topic" href="htmlpage.html">Next Chapter »</a></div>
</div>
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
        <asp:Button ID="btnSubmit" runat="server" Text="Submit" 
            onclick="btnSubmit_Click" /></td>
</tr>

</table> 
<div class="topic">
<div class="Previous"><a class="topic" href="index.html">« Previous</a></div>
<div class="movenext"><a class="topic" href="htmlpage.html">Next Chapter »</a></div>
</div>

			<hr>
			
			<!-- SmallPS -->
			<!--
			<div id="div-gpt-ad-1343810007679-4" style="width:720px;margin-left:auto;margin-right:auto;">
			</div> -->
		</div>
		
		<div id="rightcolumn">
			<div class="rightad">
				<h2>PROGRAMMING</h2>
				<a target="_blank" rel="nofollow" href="http://www.lunarpages.com/id/fundasmadeeasy/goto/fundasmadeeasy">LAY OUT</a>
				<a target="_blank" rel="nofollow" href="http://www.eukhost.com/">CODE</a>
				<a target="_blank" rel="nofollow" href="http://www.heartinternet.co.uk/">DATABASE</a>
				<a target="_blank" rel="nofollow" href="http://www.webhosting.uk.com/cloud-hosting.php">USER INTERFACE</a>
				<!-- RightTextLink -->
				<div id="rightTextLinkNeu" style="height:22px;">
				<!--
				<div id="div-gpt-ad-1362643908844-0" style="width:150px;">

			</div>-->
			</div>
			</div>
			<div class="rightad">
				<h2>REFERENCE</h2>
				
				<a target="_blank" rel="nofollow" href="http://www.altova.com/ref/?s=w3s_text&amp;q=xmlspy">ONLINE</a>
				
				<a target="_blank" rel="nofollow" href="http://www.wix.com/eteamhtml/400?utm_campaign=ma_fundasmadeeasy.com&amp;experiment_id=ma_fundasmadeeasy.comlink1_400Html&amp;embed_tags=camp&amp;utm_camp=hOUdCO-AmAMQm__j8AM">PDF</a>
				<a rel="nofollow" target="_blank" href="http://www.wix.com/eteamhtml/complete-solution?utm_campaign=ma_fundasmadeeasy.com&amp;experiment_id=ma_fundasmadeeasy.comlink2_CS">BOOKS</a>
			</div>
			<div class="rightad">
				<h2>COMPUTER</h2>
				<a target="_top" href="http://www.fundasmadeeasy.com/browsers/browsers_stats.asp">MONITOR</a>
				<a target="_top" href="http://www.fundasmadeeasy.com/browsers/browsers_os.asp">KEY BOARD</a>
				<a target="_top" href="http://www.fundasmadeeasy.com/browsers/browsers_display.asp">MOUSE</a>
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
				<a href="http://www.fundasmadeeasy.com/about/about_copyright.asp"> Copyright  2013 </a> Easy Solutions. All Rights Reserved.<br>
			</div>
		</div> 
	</div>
</div>

    </form>

</body>

