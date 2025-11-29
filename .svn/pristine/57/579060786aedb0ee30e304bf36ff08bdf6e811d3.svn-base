<%@ Page Language="C#" AutoEventWireup="true" CodeFile="LogOut.aspx.cs" Inherits="LogOut" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>
    <title> Interactive SQL LogOut</title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

    <%--<script src="files/js/AC_RunActiveContent.js" type="text/javascript"></script>
    <script src="files/js/main.js" type="text/javascript"></script>--%>
</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;">

<form id="form1" runat="server">

<div id="top">
	<%
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();   
        Response.Write(objSQLFundasCommon.FundasTopBanner(""));        
	%>

<%--    <div style="height:25px;width:1100px;background-color: #D4D4CA">
    <div id="welcome" >
        <table>
            <tr>
                <td><b>Welcome: </b></td>
                <td><asp:Label ID="lblWelcomeName" runat="server" Text=""></asp:Label></td>
                
                <td><a href="LogOut.aspx"><b> Log Out <b></a></td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </div>
    </div> 
--%>    
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>	
    
    <div id="page">
		<!-- Ads -->
		<%
		    //Top Middle Row 3 AD's    
            //Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		%>
		
		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("LogOut.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("LogOut.aspx"));
            %>		
            </div>

		<div id="main">		
            <br />
            <center >
            <h2 class="subheading"> You are Logged Out!</h2>
            </center>	

            <div style="width: 50px; height: 550px"></div>
            <br />
            <br />

<%--            <div id="conteneur">
              <div id="anim" style="margin: 0 auto;width:550px;">
    		            <script type="text/javascript">
    		                myFlashIntro('files/flash/animation', 550, 400, '#B7C9FF', 'anim', 'custom.xml');
				            </script>
              </div>
            </div>
            <!--BEGIN OF TERMS OF USE. DO NOT EDIT OR DELETE THESE LINES. IF YOU EDIT OR DELETE THESE LINES AN ALERT MESSAGE MAY APPEAR WHEN TEMPLATE WILL BE ONLINE-->
            <div id="free-flash-intro" style="position: absolute; bottom: 10px;font-size:10px;width:100%;font-size:10px;text-align:center;overflow:auto;color:#615d5d">
            <strong>flash animation</strong> on <a href="http://www.freenicetemplates.com/free-flash-animation/"><strong>flash animation</strong></a>
            </div>
--%>            <!--END OF TERMS OF USE-->


        <%
		    //Bottom Middle 2 AD's    
            //Response.Write(objSQLLeftMenu.BottomMiddle2ADs());
		%>	
		</div>
		
		<div id="rightTutLinks">
        <%
            //Response.Write(objSQLLeftMenu.RightMost3Boxes());
        %>
		
        <%
            //Response.Write(objSQLLeftMenu.MiddleWideSkyAD());
            objSQLLeftMenu = null;
        %>

		</div>

		<div style="clear:both;"></div>
		
		<hr />
		<div id="footer">
			<br>
                
			<%
                Response.Write(objSQLFundasCommon.FundaFooterCode());
		    %>			
            
			<%
                //clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
                Response.Write(objSQLFundasCommon.FooterTextCode());
                objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null; 	    
		     %>							
		</div> 
	</div>
</div>

</form>
</body>
</html>

