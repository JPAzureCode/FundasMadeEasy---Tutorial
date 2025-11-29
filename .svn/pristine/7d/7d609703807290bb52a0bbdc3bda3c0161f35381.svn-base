<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FindPeopleCount.aspx.cs" Inherits="SQLInteractiveFundas_FindPeopleCount" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Get People Count</title>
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
        <br />
        
        <table border="0" width="35%">             
            <tr>
                <td colspan="2" class="runtext14" align="center">
                    <asp:Label ID="lblDateTime" runat="server" Text="Label"></asp:Label></td>
            </tr>
            <tr>
                <td colspan="2" class="runtext14" align="center">Get People Count</td>
            </tr>
            <tr>
                <td width="35%" class="runtext15"> Start Date</td>
                <td width="65%" class="runtext15"> <asp:TextBox ID="txtStartDate" runat="server" class="tcal"></asp:TextBox> </td>
            </tr>
             <tr>
                <td width="35%" class="runtext15"> End Date</td>
                <td width="65%" class="runtext15"> <asp:TextBox ID="txtEndDate" runat="server" class="tcal"></asp:TextBox> </td>
            </tr>
            <tr>
                <td colspan="2" >&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>
                <asp:Button ID="btnGetPeopleCount" runat="server" Text="Get People Count" 
                    onclick="btnGetPeopleCount_Click" />
                </td>
            </tr>
       </table>
         &nbsp;
         <br />
        <br />
         <b>Individual People Count: </b> &nbsp;
            <font color="red" ><b><asp:Label ID="lblTotalCount" runat="server" Text=""></asp:Label></b></font>
         <br />
        <br />
          <b>Total Individual Hit Count by People : </b> &nbsp;
            <font color="red" ><b><asp:Label ID="lblIndividualHitCount" runat="server" Text=""></asp:Label></b></font>
         <br />
        <br />

        <table border="0">
            <tr>
                <td valign="top"><div id="divIndividualPeopleCount" runat="server"></div></td>
                <td valign="top"><div id="divPeopleCount" runat="server"></div></td>
            </tr>
        </table>
        
        
        
            
        </center>
    </div>
    </form>
</body>
</html>
