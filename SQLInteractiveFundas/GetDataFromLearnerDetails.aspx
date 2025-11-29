<%@ Page Language="C#" AutoEventWireup="true" CodeFile="GetDataFromLearnerDetails.aspx.cs" Inherits="SQLInteractiveFundas_GetDataFromLearnerDetails" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Data Retrieval</title>
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

</head>
<body>
    <form id="form1" runat="server">
    <div>
    <br /><br />
    <table border="0" width="35%" align="center">
        <tr>
            <td colspan="2" class="runtext14">Range of LearnerID, for Data Retrieval</td>
        </tr>    
        <tr>
            <td class="runtext15" width="35%"> Starting LearnerID: </td>
            <td  width="65%"> <asp:TextBox ID="txtStartingID" runat="server" class="inputbox"></asp:TextBox></td>
        </tr>
        <tr>
            <td class="runtext15"> Ending LearnerID: </td>
            <td> <asp:TextBox ID="txtEndingID" runat="server" class="inputbox"></asp:TextBox></td>
        </tr>
        <tr>
            <td colspan="2">&nbsp;</td>
        </tr>    
        <tr>
            <td >&nbsp;</td>
            <td >
                <asp:Button ID="btnSubmit" runat="server" Text="Submit" 
                    onclick="btnSubmit_Click" /></td>
        </tr>    

    </table>

    </div>
    </form>
</body>
</html>
