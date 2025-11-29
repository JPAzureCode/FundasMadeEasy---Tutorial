<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="Register" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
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

</head>
<body>
    <form id="form1" runat="server">
    <div>
    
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
    </div>
    </form>
</body>
</html>
