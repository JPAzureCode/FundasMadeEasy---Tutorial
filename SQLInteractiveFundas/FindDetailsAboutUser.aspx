<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FindDetailsAboutUser.aspx.cs" Inherits="SQLInteractiveFundas_FindDetailsAboutUser" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Find Details About User</title>

    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <link rel="stylesheet" type="text/css" href="tcal.css" />
	<script type="text/javascript" src="tcal.js"></script> 
     
</head>
<body>
    <form id="form1" runat="server">

    <table border="0" width="35%" align="center" >
        <tr>
            <td colspan="2" class="runtext14" align="center">Find Details About User</td>
        </tr>
        <tr>
            <td class="runtext15" width="35%">First Name</td>
            <td width="65%"><asp:TextBox ID="txtFirstName" runat="server" class="inputbox"></asp:TextBox></td>
        </tr>
        <tr>
            <td class="runtext15">Last Name</td>
            <td><asp:TextBox ID="txtLastName" runat="server" class="inputbox"></asp:TextBox></td>            
        </tr>
        <tr>
            <td class="runtext15">Join Date</td>
            <td><asp:TextBox ID="txtJoinDate" runat="server" class="tcal"></asp:TextBox></td>            
        </tr>
        <tr>
            <td colspan="2">&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="btnSubmit" runat="server" Text="Submit" 
                    onclick="btnSubmit_Click" /></td>
        </tr>
    </table>
        <br />
        <br />
        <center>
        <div id="divPeopleList" runat="server"></div>
        </center>
    </form>
</body>
</html>
