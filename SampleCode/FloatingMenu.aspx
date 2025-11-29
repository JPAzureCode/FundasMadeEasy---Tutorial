<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FloatingMenu.aspx.cs" Inherits="SampleCode_FloatingMenu" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />

        <!-- Javascript Menu for Interactive SQL Login-->
    <script src="../Javascript/myJavascriptMenu.js"></script>

    <script>
        if (!document.layers)
            document.write('<div id="divStayTopLeft" style="position:absolute; visibility:inherit;">')
</script>

<layer id="divStayTopLeft">
<table border="0" width="100%">
    <tr>
        <td>
<!--EDIT BELOW CODE TO YOUR OWN MENU-->
<table width="198" border="0" cellspacing="0" cellpadding="0">
					  <tr>
					    <td valign="top">
						  <p>
						    <h2 class="left"><span class="leftheader"><b>Interactive SQL</span></b></h2>
			<a href="SQLExampleInsert.aspx" Target="_top"><b>Insert SQL Demo</b></a>
			<a href="SQLExampleUpdate.aspx" Target="_top">Update SQL Demo</a>
			<a href="SQLExampleSelect.aspx" Target="_top">Select SQL Demo</a>
			<a href="SQLExampleDelete.aspx" Target="_top">Delete SQL Demo</a>
<br />			<a href="LoginTutorial.aspx" Target="_top">Programmer Level <br />SQL Demo</a>
<br>	<h2 class="left"><span class="leftheader"> Basic Level</span></h2>
			<a href="" Target="_top">SQL HOME</a>
			<a href="" Target="_top">SQL Intro</a>
			<a href="" Target="_top">SQL Syntax</a>
			<a href="" Target="_top">SQL Select</a>
			<a href="" Target="_top">SQL Distinct</a>
			<a href="" Target="_top">SQL Where</a>
			<a href="" Target="_top">SQL and &amp; Or</a>
			<a href="" Target="_top">SQL Order By</a>
			<a href="" Target="_top">SQL Insert</a>
			<a href="" Target="_top">SQL Update</a>
			<a href="" Target="_top">SQL Delete</a>
 
	<br>

		<h2 class="left"><span class="leftheader">SQL Functions</span></h2>
			<a href="" Target="_top">SQL avg()</a>
			<a href="" Target="_top">SQL count()</a>
			<a href="" Target="_top">SQL first()</a>
			<a href="" Target="_top">SQL last()</a>
			<a href="" Target="_top">SQL max()</a>
			<a href="" Target="_top">SQL min()</a>
			<a href="" Target="_top">SQL sum()</a>
			<a href="" Target="_top">SQL Group By</a>
			<a href="" Target="_top">SQL Having</a>
			<a href="" Target="_top">SQL ucase()</a>
			<a href="" Target="_top">SQL lcase()</a>
			<a href="" Target="_top">SQL mid()</a>
			<a href="" Target="_top">SQL len()</a>
			<a href="" Target="_top">SQL round()</a>
			<a href="" Target="_top">SQL now()</a>
			<a href="" Target="_top">SQL format()</a>
			<a href="" Target="_top">SQL mid()</a>
			<a href="" Target="_top">SQL len()</a>
			<a href="" Target="_top">SQL round()</a>
			<a href="" Target="_top">SQL now()</a>
			<a href="" Target="_top">SQL format()</a>


						  </p>
						</td>
					  </tr>
					</table>
</td>
        <td>
        <div id="main">
        <h1 class="mainheading">Learn From <span class="style_h1"> - Interactive SQL</span></h1><br />
            <!-- Error message from other pages -->
 
            
            <br />
            <div class="topic">
            <div class="Previous"><a class="topic" href="#">« Previous Chapter</a></div>
            <div class="movenext"><a class="topic" href="SQLExampleUpdate.aspx">Next Chapter » Update SQL</a></div>
            </div>
 
            <h2 class="subheading">SQL Tutorial - Insert SQL Statement</h2>
 
            <br />
            <div class="runtext15">
                Shown below is some simple SQL, giving you the feel of Interactive SQL.<br />
                <br />
        
                The Page Loads with a New Employee Table, every time you visit.<br /><br />
                Here you can learn SQL DML Statements "Insert", "Update", "Select" and "Delete".</br>
                <br />
 
                Here all the SQL Statements are Executed on the same Employee Table.<br />
                You are expected to copy and paste the SQL Statements in the Text Area and execute.<br />
                The result you can see in the Grid Below.<br /><br />                
 
                You can write Your Own Insert SQL statements, for the Employee Table below and have a good learning experience.
        
                <br />       <br />
                <div class="highlightregister">
                If You are looking to learn Programmer level SQL, Click to <a class="topic" href="RegisterUser.aspx">Register</a>       
                </div>
                <br /><br />
        
 
        
                <h2 class="subheading">The INSERT INTO Statement</h2>
                <br /><br />
                The INSERT INTO statement is used to insert a new row in a table. <br /><br />
                <b>SQL INSERT INTO Syntax</b> <br /><br />
 
                INSERT INTO statement in two ways. <br /><br />
 
                The first way doesn't specify the column names, only their values:<br /> <br />
                Note: Values of the columns need to be specified in the same order as in the Database Table.<br /><br />
 
                        <div class="codehighlight">
                        INSERT INTO table_name<br />
                        VALUES (value1, value2, value3,...)
                        <br />
                        </div> 
                <br /> 
 
                The second way specifies both the column names and the values to be inserted:<br /><br />
                Note: Here the columns of the Table can be specified in any order provided the values are in the same order.<br /><br />
                    <div class="codehighlight">
                INSERT INTO table_name (column1, column2, column3,...)<br />
                VALUES (value1, value2, value3,...)</div> <br /><br />
                
        
            <br />
            
        
           <h2 class="subheading">SQL INSERT INTO Example</h2>
                <br />
                <table border="0"><tr valign="bottom" ><td><h2>Table Name :</h2></td><td class="runtext14" >Employee63308May2013190536 </td></tr></table>
                
                <table border="1" cellpadding="5" width="50%" >
                    <tr>
                        <td class="tableheader">Column Name</td>
                        <td class="tableheader">Data Type</td>
                        <td class="tableheader">&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="tablerows">EmployeeID (PK) </td>
                        <td class="tablerows">varchar(50)</td>
                        <td class="tablerows">Not Null</td>
                    </tr>
                    <tr>
                        <td class="tablerows">FirstName</td>
                        <td class="tablerows">varchar(50)</td>
                        <td class="tablerows">Not Null</td>
                    </tr>
                    <tr>
                        <td class="tablerows">LastName</td>
                        <td class="tablerows">varchar(50)</td>
                        <td class="tablerows">Not Null</td>
                    </tr>
                    <tr>
                        <td class="tablerows">DateOfBirth</td>
                        <td class="tablerows">datetime</td>
                        <td class="tablerows">Allows Null</td>
                    </tr>
                    <tr>
                        <td class="tablerows">Qualification</td>
                        <td class="tablerows">varchar(50)</td>
                        <td class="tablerows">Allows Null</td>
                    </tr>
                    <tr>
                        <td class="tablerows">Country</td>
                        <td class="tablerows">varchar(50)</td>
                        <td class="tablerows">Allows Null</td>
                    </tr>
                </table>
                <br />
            EmployeeID is the Primary Key(PK). 
            <br /><br />
           <div class="codehighlight">
           Insert into Employee63308May2013190536 (EmployeeID, FirstName, LastName, DateOfBirth, Qualification,Country) <br />
               values  ('Emp001','Smith','Jhon','2-Apr-1992','Bachelors of Engg','USA');
           </div>
           
           <div class="codehighlight">
            Insert into Employee63308May2013190536 (EmployeeID, FirstName, LastName, DateOfBirth, Qualification,Country) <br />
               values  ('Emp002','George','Simpson','4-Mar-1984','Bachelors of science','USA');</td>
            </div> 
 
            <div class="codehighlight">
            Insert into Employee63308May2013190536 (EmployeeID, FirstName, LastName, DateOfBirth, Qualification,Country) <br />
               values  ('Emp003','Arnold','Roger','7-Jun-1991','Bachelors of science','India');
            </div> 
 
            <br />
            <h2 class="subheading">Execute :</h2>
 
            <textarea name="txtSQLInsert" rows="10" cols="90" id="txtSQLInsert" class="sqlinputbox">
</textarea>
                <br /><br />
             <input type="submit" name="btnSubmit" value="View Result" id="btnSubmit" /> &nbsp;&nbsp;&nbsp;&nbsp;        
                <br /><br />
 
                <h2 id="h2">Current status of Table:</h2>
                <div id="divGridViewResult">
	<table border="1" cellpadding="5" >
		<tr class="tableheader">
			<td><div>EmployeeID</div></td>
			<td><div>FirstName</div></td>
			<td><div>LastName</div></td>
			<td><div>DateOfBirth</div></td>
			<td><div>Qualification</div></td>
			<td><div>Country</div></td>
		</tr>
		<tr>
			<td><div class="tablerows">null</div></td>
			<td><div class="tablerows">null</div></td>
			<td><div class="tablerows">null</div></td>
			<td><div class="tablerows">null</div></td>
			<td><div class="tablerows">null</div></td>
			<td><div class="tablerows">null</div></td>
		</tr>
	</table>
	</div><br /><br />
               
    </div>
 
    <div class="topic">
    <div class="Previous"><a class="topic" href="#">« Previous Chapter</a></div>
    <div class="movenext"><a class="topic" href="SQLExampleUpdate.aspx">Next Chapter » Update SQL</a></div>
    </div>
 
        </div> <!-- closing Main Div -->

        
        </td>
    </tr>
</table>
<!--END OF EDIT-->
<script type="text/javascript">


    //Enter "frombottom" or "fromtop"
    var verticalpos = "fromtop"

    if (!document.layers)
        document.write('</div>')

    function JSFX_FloatTopDiv() {
        var startX = 3,
	startY = 210;
        var ns = (navigator.appName.indexOf("Netscape") != -1);
        var d = document;
        function ml(id) {
            var el = d.getElementById ? d.getElementById(id) : d.all ? d.all[id] : d.layers[id];
            if (d.layers) el.style = el;
            el.sP = function (x, y) { this.style.left = x; this.style.top = y; };
            el.x = startX;
            if (verticalpos == "fromtop")
                el.y = startY;
            else {
                el.y = ns ? pageYOffset + innerHeight : document.body.scrollTop + document.body.clientHeight;
                el.y -= startY;
            }
            return el;
        }
        window.stayTopLeft = function () {
            if (verticalpos == "fromtop") {
                var pY = ns ? pageYOffset : document.body.scrollTop;
                ftlObj.y += (pY + startY - ftlObj.y) / 8;
            }
            else {
                var pY = ns ? pageYOffset + innerHeight : document.body.scrollTop + document.body.clientHeight;
                ftlObj.y += (pY - startY - ftlObj.y) / 8;
            }
            ftlObj.sP(ftlObj.x, ftlObj.y);
            setTimeout("stayTopLeft()", 10);
        }
        ftlObj = ml("divStayTopLeft");
        stayTopLeft();
    }
    JSFX_FloatTopDiv();
</script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
    </div>
    </form>
</body>
</html>
