<%@ Page Language="C#" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="HTMLForms.aspx.cs" Inherits="Funda_HTML_HTMLForms" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
            clsHTMLFundasMenu objHTMLFUndasMeta = new clsHTMLFundasMenu();
                
            Response.Write(objHTMLFUndasMeta.HTMLMetaTags());
            objHTMLFUndasMeta = null;    
    %>

    <title> HTML Form Tag </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;">

<form id="form1" runat="server">

<div id="top">
	<%
        //Top Banner Image     
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/Funda_html/HTMLForms.aspx"));        
	%>
	
    <% 
        //Top Bar Immediately after the Top Banner
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">
        <%-- Required piece of html related to Alignment --%>
		<%--<div style="clear:both;"></div>--%>
		
		<div id="leftTutLinks">
            <%
                clsHTMLFundasMenu objHTMLFUndasMenu = new clsHTMLFundasMenu();
                
                //Left Menu
                Response.Write(objHTMLFUndasMenu.GetHTMLTutorialLeftMenu("HTMLForms.aspx"));
                objHTMLFUndasMenu = null;
            %>
		</div>  <!-- Closing div leftTutLinks -->

		<div id="main">	
        
            <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		    %>
            
            <div style="clear:both;"></div>
		
            <%--<h1 class="mainheading">Learn HTML <span class="style_h1"> - Attributes </span></h1><br />--%>            

            <br />

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLIframe.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLLayouts.aspx">Next Chapter »</a></div>
            </div>
            <br />
            
            <h2 class="subheading">HTML Tutorial - <span class="style_h1">HTML Forms </span></h2>

            <br />
            <div class="runtext15">
    
            This &lt;form&gt; Tag is widely used in the web development for sending data to the server.<br /><br />

            Any application form, email form, login form use this &lt;form&gt; Tag. The data is usually submitted to web pages developed in
            ASP, PHP, ASP.net etc. These web pages access the data submitted to them and do further processing on the server, based on the requiremnt.<br /><br />

            The &lt;form&gt; Tag contains Textboxes, Textarea, CheckBoxes, Radio buttons, dropdown lists and submit buttons. All these HTML elements 
            are created using the &lt;input&gt; Tag with varying "type" attribute.<br /><br />

            The syntax of &lt;form&gt; Tag is as shown below.<br /><br />

            <div class="codehighlight">
                &lt;form action="server based webpage" method="posting method"&gt;<br />
                    &nbsp;&nbsp;&nbsp;&nbsp;form elements like Textboxes, Textarea, CheckBoxes, Radio buttons etc.<br />
                &lt;/form&gt;
            </div>
            <br />

            Frequently used &lt;form&gt; Tag attributes.<br /><br />

            <table border="1" cellpadding="5" style="border-color: #086D9C; border-collapse:collapse;">
		        <tr class="tableheader">
			        <td class="tablerows">Attribute</td>
			        <td class="tablerows">Description</td>
		        </tr>
		        <tr>
			        <td align="left" class="tablerows">action</td>
			        <td align="left" class="tablerows">The server side webpage URL of the webpage that will accept the data submitted</td>
		        </tr>
                <tr>
			        <td align="left" class="tablerows">method</td>
			        <td align="left" class="tablerows">The method can take two values "GET" or "POST". 
                        This determines how the data is passed to the server side webpage.</td>
		        </tr>		        

            </table>

            <br />

            <h2 class="subheading">TextBox Fields</h2><br />

            Single line input TextBox Fields are created using the<span class="highligth">&lt;input&gt; Tag</span> with <span class="highligth">"type"</span>
             attribute as <span class="highligth">"text"</span>.<br /><br />
            
            <table width="95%" border="1" cellpadding="0" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
                
                <tr>
                    <td width="60%" class="tablerows"><br />

                    	&nbsp;&lt;form&gt;<br />
		                &nbsp;&nbsp;&nbsp;    Name: &nbsp;&lt;Input type="text" name="txtName" &gt;<br />
		                &nbsp;&nbsp;&nbsp;    Age: &nbsp;&lt;Input type="text" name="txtAge" &gt;<br />
		                &nbsp;&nbsp;&nbsp;    Sex: &nbsp;&lt;Input type="text" name="txtSex" &gt;<br />                        
	                    &nbsp;&lt;/form&gt;<br />

                        <br />
                    </td>
                    <td width="40%" class="tablerows"><br />

                        <table border="0">
                            <tr>
                                <td class="runtext15">&nbsp;&nbsp;&nbsp; Name:</td> <td>  <Input type="text" name="txtName" ></td>
                            </tr>
                            <tr>
                                <td class="runtext15">&nbsp;&nbsp;&nbsp; Age:</td> <td>  <Input type="text" name="txtAge" ></td>
                            </tr>
                            <tr>
                                <td class="runtext15">&nbsp;&nbsp;&nbsp; Sex:</td> <td>  <Input type="text" name="txtSex" > </td>
                            </tr>
                        </table>
                    	<br />   
                                                
                    </td>
                </tr>
           </table>
            <br />

            <h2 class="subheading">Password Fields</h2><br />

            Password Fields are created using the<span class="highligth">&lt;input&gt; Tag</span> with <span class="highligth">"type"</span>
             attribute as <span class="highligth">"password"</span>.<br /><br />
            
            <table width="95%" border="1" cellpadding="0" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
                
                <tr>
                    <td width="60%" class="tablerows"><br />

                    	&nbsp;&lt;form&gt;<br />
		                &nbsp;&nbsp;&nbsp;    Password: &nbsp;&lt;Input type="password" name="txtPwd"  value="123" &gt;<br />
	                    &nbsp;&lt;/form&gt;<br />

                        <br />
                    </td>
                    <td width="40%" class="tablerows"><br />

                        <table border="0">
                            <tr>
                                <td class="runtext15">&nbsp;&nbsp;&nbsp; Password:</td> <td>  <Input type="password" name="txtPwd" value="123" ></td>
                            </tr>
                        </table>
                    	<br />   
                                                
                    </td>
                </tr>
           </table>
           <br />
           Note: The value attribute with "123" shows in the password field as asterix or circle.
           <br /><br />

            <h2 class="subheading">Radio Buttons</h2><br />

            Radio Buttons created using the<span class="highligth">&lt;input&gt; Tag</span> with <span class="highligth">"type"</span>
             attribute as <span class="highligth">"radio"</span>.<br /><br />

            This Radio Buttons are used when one of the options have to be choosen.<br /><br />
            
            <table width="95%" border="1" cellpadding="0" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
                
                <tr>
                    <td width="70%" class="tablerows"><br />

                    	&nbsp;&lt;form&gt;<br />
		                &nbsp;    &lt;Input type="radio" name="Course" value="Arts" &gt; Arts<br />
		                &nbsp;    &lt;Input type="radio" name="Course" value="Science" &gt; Science<br />
		                &nbsp;    &lt;Input type="radio" name="Course" value="Commerce" &gt; Commerce<br />                        
	                    &nbsp;&lt;/form&gt;<br />

                        <br />
                    </td>
                    <td width="30%" class="tablerows">

                        &nbsp;&nbsp;&nbsp;<Input type="radio" name="Course" value="Arts" > Arts <br />
                        &nbsp;&nbsp;&nbsp;<Input type="radio" name="Course" value="Science" > Science <br />
                        &nbsp;&nbsp;&nbsp;<Input type="radio" name="Course" value="Commerce" > Commerce
                    	<br />   
                                                
                    </td>
                </tr>
           </table>
            <br />

            <h2 class="subheading">Checkboxes</h2><br />

            Checkboxes created using the<span class="highligth">&lt;input&gt; Tag</span> with <span class="highligth">"type"</span>
             attribute as <span class="highligth">"checkbox"</span>.<br /><br />

            This checkbox are used when one or more of the options have to be choosen.<br /><br />
            
            <table width="95%" border="1" cellpadding="0" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
                
                <tr>
                    <td width="70%" class="tablerows"><br />

                    	&nbsp;&lt;form&gt;<br />
		                &nbsp;    &lt;Input type="checkbox" name="Subject" value="Physics" &gt; Physics<br />
		                &nbsp;    &lt;Input type="checkbox" name="Subject" value="Biology" &gt; Biology<br />
		                &nbsp;    &lt;Input type="checkbox" name="Subject" value="Social" &gt; Social<br />                        
	                    &nbsp;&lt;/form&gt;<br />

                        <br />
                    </td>
                    <td width="30%" class="tablerows">

                        &nbsp;&nbsp;&nbsp;<Input type="checkbox" name="Subject" value="Physics" > Physics <br />
                        &nbsp;&nbsp;&nbsp;<Input type="checkbox" name="Subject" value="Biology" > Biology <br />
                        &nbsp;&nbsp;&nbsp;<Input type="checkbox" name="Subject" value="Social" > Social
                    	<br />   
                                                
                    </td>
                </tr>
           </table>
            <br />

            <h2 class="subheading">Dropdown List</h2><br />

            Dropdown List created using the<span class="highligth">&lt;select&gt; Tag</span>.
            The &lt;option&gt; Tag is used inside the &lt;select&gt; Tag, to provide with different options.
            <br /><br />

            This Dropdown List are used when more than one option has to be shown in a list.<br /><br />
            
            <table width="95%" border="1" cellpadding="0" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
                
                <tr>
                    <td width="70%" class="tablerows"><br />

                    	&nbsp;&lt;form&gt;<br />
                        &nbsp;&lt;select&gt;<br />
                        &nbsp;&lt;option value="Biology" &gt; Biology &lt;/option&gt;<br />
                        &nbsp;&lt;option value="Physics" selected&gt; Physics &lt;/option&gt;<br />    
                        &nbsp;&lt;option value="Social" &gt; Social &lt;/option&gt;<br />  
                        &nbsp;&lt;/select&gt;<br />
	                    &nbsp;&lt;/form&gt;<br />

                        <br />
                    </td>
                    <td width="30%" class="tablerows">

                     &nbsp;&nbsp;&nbsp;<select>
                     <option value="Biology" > Biology </option>
                     <option value="Physics" selected> Physics </option>
                     <option value="Social" > Social </option>
                     </select>
                        
                    	<br />   
                                                
                    </td>
                </tr>
           </table>
           <br />

           Note: The attribute "selected" in the &lt;option&gt; Tag makes "Physics" as the selected option in the Dropdown List. 
           <br /><br />

            <h2 class="subheading">Form using Text Fields and Submit Buttton</h2><br />            

            Shown below is an classic example of web form submiting Text Fields and the server side web page processing it.<br /><br />
            
            <table width="100%" border="1" cellpadding="0" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
                
                <tr>
                    <td class="tablerows"><br />

                        &nbsp;&lt;!DOCTYPE html&gt;<br />
                        &nbsp;&lt;html&gt;<br />
                        &nbsp;&lt;body&gt;<br />
                    	&nbsp;&lt;form name="form1" action="SubmittedForm.aspx" <br />method="Post"&gt;<br />
                        &nbsp;    Name:&lt;Input type="text" name="txtName" value="Harry"&gt;<br />
		                &nbsp;    Age:&lt;Input type="text" name="txtAge" value="32"&gt;<br />
		                &nbsp;    Sex:&lt;Input type="text" name="txtSex" value="Male"&gt;<br />  
                        &nbsp;&lt;input type="submit" value="Submit" &gt;<br /><br />
                        &nbsp;&lt;p style="color: #990000" &gt; On clicking the Submit Button data will be sent to &lt;/p&gt;<br /><br />
	                    &nbsp;&lt;/form&gt;<br />
                        
                        &nbsp;&lt;/body&gt;<br />
                        &nbsp;&lt;/html&gt;

                        <br />
                    </td>
                    <td class="tablerows">

                     <iframe  id="Iframe3"  src="LoadIframeForm.aspx" style="overflow-y: scroll;border-color:#086D9C" width="300" height="350" runat="server"></iframe>
                        
                    	<br />   
                                                
                    </td>
                </tr>
           </table>
          
            <br />
             
            <h2 class="subheading">Form using CheckBoxes and Submit Buttton</h2><br />            

            Shown below is an classic example of web form submiting Checkboxes and the server side web page processing it.<br /><br />
            <p style="color: #990000"> color</p>
            <table width="100%" border="1" cellpadding="0" cellspacing="0" style="border-color: #086D9C; border-collapse:collapse;">
                
                <tr>
                    <td class="tablerows"><br />

                        &nbsp;&lt;!DOCTYPE html&gt;<br />
                        &nbsp;&lt;html&gt;<br />
                        &nbsp;&lt;body&gt;<br />
                    	&nbsp;&lt;form name="form1" action="SubmittedForm.aspx" <br />method="Post"&gt;<br />
                        &nbsp;    &lt;Input type="checkbox" name="Subject" value="Physics" &gt; <br />Physics<br />
		                &nbsp;    &lt;Input type="checkbox" name="Subject" value="Biology" &gt; <br />Biology<br />
		                &nbsp;    &lt;Input type="checkbox" name="Subject" value="Social" &gt; <br />Social<br />  
                        &nbsp;&lt;input type="submit" value="Submit" &gt;<br /><br />
                        &nbsp;&lt;p style="color: #990000" &gt; Click on the checkbox and submit using the Submit Button data will be sent to &lt;/p&gt;<br /><br />
	                    &nbsp;&lt;/form&gt;<br />
                        
                        &nbsp;&lt;/body&gt;<br />
                        &nbsp;&lt;/html&gt;

                        <br />
                    </td>
                    <td class="tablerows">

                     <iframe  id="Iframe4"  src="LoadIframeChkForm.aspx" style="overflow-y: scroll;border-color: #086D9C;" width="300" height="400" runat="server"></iframe>
                        
                    	<br />   
                                                
                    </td>
                </tr>
           </table>                      
             
            <br /><br />

            <%--To Know about more HTML Tags reffer to <a href="#">Tags List</a>.<br /><br />--%>

            </div>  <!-- closing runtext15 -->

            <div class="topic">
            <div class="Previous"><a class="topic" href="HTMLIframe.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="HTMLLayouts.aspx">Next Chapter »</a></div>
            </div>
            <br />

        <%
		    //Bottom Middle 2 AD's    
            Response.Write(objSQLLeftMenu.BottomMiddle2ADs());
		%>			
		</div> <!-- Closing Div for main -->
		
		<div id="rightTutLinks">
        <%
            //Right Most 3 AD's
            Response.Write(objSQLLeftMenu.RightMost3Boxes());
        %>
		
        <%
            //Flying in the Sky AD in the Middle of the webpage
            Response.Write(objSQLLeftMenu.MiddleWideSkyAD());
        %>

		</div> <!-- Closing div rightTutLinks -->

		<div style="clear:both;"></div>

		<hr />
		<div id="footer">
			<br>
                
			<%
                //If decide to put any footer Links use this Method	 	    
                Response.Write(objSQLFundasCommon.FundaFooterCode());
		    %>			
            
			<%
                //For Footer Text HTML
                Response.Write(objSQLFundasCommon.FooterTextCode());
                objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null; 	    
		     %>							
		</div> 
	</div> <!-- Closing div page -->
</div> <!-- Closing div top -->

</form>
</body>
</html>