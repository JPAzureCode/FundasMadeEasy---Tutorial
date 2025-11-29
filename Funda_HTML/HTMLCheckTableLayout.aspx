<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HTMLCheckTableLayout.aspx.cs" Inherits="Funda_HTML_HTMLCheckTableLayout" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Execute </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <script language="javascript" type="text/javascript">

        function RefreshParent(Path) {

            if (Path != '')
                document.getElementById('iframeHTMLResult').src = Path;
            else
                document.getElementById('iframeHTMLResult').src = 'IframeDefaultText.html';
        }

    </script>

</head>
<body>
    <form id="form1" runat="server">

    <table width="100%" border="0" cellpadding="5" cellspacing="0">
    <tr>
        <td colspan="2">
            
            <%--<div class="ADBorder">
                <img src="../AD Images/CheckOutTopAD.jpg" width="1337" height="97" />
            </div>--%>

            <div align="center">
    <% 
        //Top Bar Immediately after the Top Banner
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.TopMiddle3ADs());
    %>
            </div>

        </td>
    </tr>
    <tr>
        <td colspan="2" align="center">
            
            <asp:Button ID="btnExecuteHTML" runat="server" Text="Execute HTML" 
                onclick="btnExecuteHTML_Click" />

            <span style="float:right;"><a href="http://www.FundasMadeEasy.com"><span class="ExecuteHTMLText">www.FundasMadeEasy.com</span></a>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>
        </td>
    </tr>
    <tr>
        <td>
            <asp:TextBox ID="textareaHTMLCode" runat="server" Columns="35" Rows="10" 
                CssClass="textArea_input" TextMode="MultiLine"></asp:TextBox>
            <%--<textarea class="textArea_input" id="textareaHTMLCode" wrap="logical" rows="10" cols="30" cssclass="textArea_input"></textarea>--%>
        </td>
        <td>
            <iframe id="iframeHTMLResult" class="iframe_output" frameborder="0" name="view" src="" width="450"></iframe>
        </td>
    </tr>
    <tr>
   	    <td  colspan="2">
            <div class="ExecuteHTMLText">
		    Edit the HTML code above and click "Execute HTML" button to view the result.
            </div>
        </td>
    </tr>
    </table>
    </form>
</body>
</html>
