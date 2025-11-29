<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HitCountForTheDay.aspx.cs" Inherits="HitCountForTheDay" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hit Count For the Day</title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <link rel="stylesheet" type="text/css" href="tcal.css" />
	<script type="text/javascript" src="tcal.js"></script> 

</head>
<body>
    <form id="form1" runat="server">
    <div>
        <center>
        <table border="0" align="center" width="75%">
            <tr>
                <td align="right"><a href="LogOutAnalysis.aspx">LogOut</a></td>
            </tr>
            <tr>
                <td>&nbsp;</td>
            </tr>

        </table>

        <asp:Label ID="lblErrorMsg" runat="server" Text="" ForeColor="#990000" Font-Bold="True"></asp:Label>
        <br />

        <asp:Label ID="lblDateTime" runat="server" Text="Label"></asp:Label>
        <br />

        Get the Hit Count Data for &nbsp;
        <asp:TextBox ID="txtHitDate" runat="server" class="tcal"></asp:TextBox>  &nbsp;
        <br />

        <asp:Button ID="btnClearData" runat="server" Text="Clear Data" onclick="btnClearData_Click" />
        <br />

        Client IP's&nbsp;
        <asp:TextBox ID="txtClientIP" runat="server" size="500" Width="400"></asp:TextBox>  &nbsp;
        <br />

        <asp:Button ID="btnGetHitCount" runat="server" Text="Get Hit Count" onclick="btnGetHitCount_Click" />
        <br /><br />

        <b>Total Count: </b> &nbsp;
        <font color="red" ><b><asp:Label ID="lblTotalCount" runat="server" Text=""></asp:Label></b></font>
        <br /><br />

        <div id="divTutorialWiseHits" runat="server"></div>
        <br />

        <div id="divHitCountFortheDay" runat="server"></div>
        <br />

        </center>
    </div>
    </form>
</body>
</html>
