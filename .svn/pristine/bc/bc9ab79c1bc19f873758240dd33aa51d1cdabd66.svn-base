<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HTMLLayoutUsingDiv.aspx.cs" Inherits="Funda_HTML_HTMLLayoutUsingDiv" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Comments </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <style>
#ads
{
 background-color: #ffffff;
 position:absolute;
 height: 104px;
 width:100%;
 top:0px;
 min-width:903px;
}

#content
{
 background-color: #e5eecc;
 position:absolute;
 height:auto;
 top:100px;
 bottom:20px;
 width:100%;
 border-top:solid #c3c3c3 1px;
 min-width:903px;
 min-height:400px;
}

#sourcecode
{
 position:absolute;
 height:auto;
 left:10px;
 top:5px;
 bottom:40px;
 width:48%;
}

#textareaCode
{
 position:absolute;
 height:99%;
 width:99%;
 top:30px;
 bottom:10px;
 border:1px solid #d3d3d3; 
 resize: none;
 min-width:400px;
 min-height:350px; 
}

#footer
{
 position:absolute;
 width:893px;
 height:20px;
 bottom:-20px;
 color:#617f10;
 font-family:verdana;
 font-size:90%;
 padding-left:10px;
 background-color: #e5eecc;
}

#result
{
 position:absolute;
 height:auto;
 right:10px;
 top:5px;
 bottom:40px;
 width:48%;
}

#iframeResult
{
 position:absolute;
 background-color: #ffffff;
 height:99%;
 top:30px;
 bottom:10px;
 width:100%;
 border:1px solid #d3d3d3;
 min-width:400px;
 min-height:350px; 
}

#submitBTN
{
 font-family:verdana;
 right:5px;
 position:absolute;
 top:0px;
 width:130px;
}

.headerText
{
color:#617f10;
position:absolute;
font-family:verdana;
font-size:90%;
top:8px;
}

    </style>

</head>
<body>
    <form id="form1" runat="server">

    <div id="ads">
        <img src="../AD Images/CheckOutTopAD.jpg" />
    </div>
    
    <div id="content">
    
        

        <div id="sourcecode">
            <div class="headerText">Source Code:</div>

            <div style="right:10px;">
			<input id="submitBTN" type="button" value="Submit Code &raquo;" 
                onclick="submitTryit()"  />
            </div>

            <textarea class="code_input" id="textareaCode" wrap="logical" rows="10" cols="50"></textarea>
        </div>


        <div id="result">
            <div class="headerText">Result:</div>
            <iframe id="iframeResult" class="result_output" frameborder="0" name="view" src="" width="400"></iframe>
            
        </div>

	    <div style="clear:both;"></div>
	    <div id="footer">
		    Edit the code above and click "Submit Code" to see the result.
	    </div>
        

    </div>

    </form>
</body>
</html>
