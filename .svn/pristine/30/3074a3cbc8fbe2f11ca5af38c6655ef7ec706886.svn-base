<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HTMLPreview.aspx.cs" Inherits="HTMLPreview" %>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>HTML Preview</title>
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />
    
    
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <asp:TextBox runat="server" ID="txtHtmlCode" TextMode="MultiLine" class="code_input" Rows="25" Columns="25"></asp:TextBox>

        <!-- src="HTML_For_Preview.html" -->
        <iframe  id="HTMLIframe" class="result_output"  width="250" src="RetrieveHTML.aspx?Default=HTMLDefaultValues&TBL=HTMLPreview&Field=HTMLPreview_one"></iframe> 
        <iframe  id="Iframe1" class="result_output"  width="250" src="RetrieveHTML.aspx?Default=HTMLDefaultValues&TBL=HTMLPreview&Field=HTMLPreview_one"></iframe> 
        <br /><br />
        <asp:Button ID="btnSubmit" runat="server" Text="Execute HTML" 
            onclick="btnSubmit_Click" />

    </div>
    </form>
</body>
</html>
