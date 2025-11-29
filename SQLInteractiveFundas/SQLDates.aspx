<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLDates.aspx.cs" Inherits="SQLInteractiveFundas_SQLDates" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Date Functions </title>
    <!-- Main -->
    <link rel="stylesheet" type="text/css" href="../javascript/mainstyle.css">
    <link href="../Styles/Site.css" rel="stylesheet" type="text/css" />
   
</head>
<!-- body -->

<body style="position: relative; min-height: 100%; top: 0px;">

<form id="form1" runat="server">
<div id="top">
	<%
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLDates.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLDates.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLDates.aspx"));
            %>
		</div>

		<div id="main">			
		    <!-- Ads -->
		    <%
		        //Top Middle Row 3 AD's    
                Response.Write(objSQLLeftMenu.TopMiddle3ADs());
		    %>
		    <div style="clear:both;"></div>
       
            <br />

            <div class= "topic">
            <div class="Previous"><a class= "topic" href="SQLViews.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLNulls.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Date Functions</h2>
            <br />

            <div class="runtext15">
                  
                &#39;Date Functions &#39; are means by which we can retrieve or convert dates as per the format we require.<br /><br />

                <h2 class="subheading">Date Datatypes</h2>
                <br />

                The &#39;Date Functions&#39; can be used to convert a date to the format that matches the format of the date column in a table. 
                When we create a column that accepts date, we have to set the format of the date that can be inserted into this column. By Default 
                SQL Server date datatype column will accept 'YYYY-MM-DD'. Similarly other date datatypes have default
                 values which are listed below. So keeping the format of the date column in mind we have to convert the 
                 data for the date column to the required format.           
                <br />

                <ul>
                <li> Date - 'YYYY-MM-DD'</li> 
                    <li>Time - 'hh:mm:ss[.nnnnnnn]'</li>
                    <li> SmallDateTime - 'YYYY-MM-DD hh:mm:ss'</li> 
                    <li>DateTime - 'YYYY-MM-DD hh:mm:ss[.nnn]'</li> 
                    <li> DateTime2 - 'YYYY-MM-DD hh:mm:ss[.nnnnnnn]'</li> 
                    <li>DateTimeOffset - 'YYYY-MM-DD hh:mm:ss[.nnnnnnn] [+|-]hh:mm'</li>                     
                </ul>       

                <h2 class="subheading">The Date Datatype Example</h2>
                <br /> 
                                          
                <div class="codehighlight">
                        INSERT INTO 
                        Employees<br />
                        (EmployeeID, EmployeeName,DateOfBirth,DesignationID,DeptID,PhoneNo,City)
                        <br />
                        VALUES                      
                        (9, 'Anthony Frank', '1988-02-22', 2, 2,'323 243 49', 'San Francisco'); 
                </div> 
                <br /> 

                Note: In 'Employees' table, the DateOfBirth column is of 'smalldatetime' datatype. So when we omit the time portion of the 
                datatype, SQL Server will append by default "00:00:00" to the value you are entering after checking to see if it is in the correct 
                format.                 
                <br /><br /> 

                <h2 class="subheading">SQL Server Built in Date Functions</h2>
                <br />

                SQL Server has a lot of builtin date function of which a few are mentioned below. Their functions are as defined.
                <br />

                <ul>
                    <li> SYSDATETIME ()  - returns the date and time of the computer that is running SQL Server in the datatype form of a datetimeoffset(7).</li> 
                    <li>SYSDATETIMEOFFSET() - returns the date and time of the computer that is running SQL Server in the datatype form of a datetime2(7) </li>                    
                    <li>GETDATE() returns the date and time of the computer that is running SQL Server in the datatype form of a datetimeoffset(7). This can replace the
                    SYSDATETIME() function  when the nano second part is not required.</li>                        
                </ul>
                <br />

                <h2 class="subheading">Other SQL Date Time Functions Syntax And Examples</h2> 
                <br />

                <div class="codehighlight">
                    Syntax:<br />
                    DATEADD (datepart , number, date )  <br /> <br />
                    Example:<br />
                      Select DATEADD(day, 5, getdate()) as FutureDate
                        <br />
                </div> 
                <br /> 

                DATEADD() function adds a certain interval of time to the specified date and time value. <%--The return data type is of the date argument. Datepart is 
                the parameter that specifies on which part of the date to return a new value. Number parameter is used to increment the datepart. The date tells 
                which date from the new date is to be added.--%> In the above example the date will be the current date as we use the getdate() function,
                so it will add 5 to the current date and give you the result.
                <br /><br />              

               <div class="codehighlight">
                   Syntax:<br />
                      DATEDIFF ( datepart , startdate , enddate ) <br /> <br />
                      Example:<br />
                      SELECT DATEDIFF(day, '2013-05-25', '2013-05-30') AS DifferenceOfDays
                        <br />
               </div> 
               <br /> 

               DATEDIFF returns the difference between two specified date elements. In DATEDIFF function, the start date is subtracted from end date. If start date is
               later than the end date, a negative value is returned. In the above example it returns a value of 5.       
               <br /> 
               <br />

               <div class="codehighlight">
                   Syntax:<br />
                      DATEPART ( datepart , date ) <br /> <br />
                      Example:<br />
                        Select DatePart(year, '2009-02-13 18:35:06.523') ------	2009  <br /> <br />
                        Select DatePart(quarter, '2009-02-13 18:35:06.523') ------ 1  <br /> <br />
                        Select DatePart(month, '2009-02-13 18:35:06.523') ------ 2  <br /> <br />
                        Select DatePart(dayofyear, '2009-02-13 18:35:06.523') ------ 44  <br /> <br />
                        Select DatePart(day, '2009-02-13 18:35:06.523') ------ 13  <br /> <br />
                        Select DatePart(week, '2009-02-13 18:35:06.523') ------ 7  <br /> <br />
                        Select DatePart(weekday, '2009-02-13 18:35:06.523') ------ 6  <br /> <br />
                        Select DatePart(hour, '2009-02-13 18:35:06.523') ------	18  <br /> <br />
                        Select DatePart(minute, '2009-02-13 18:35:06.523') ------ 35  <br /> <br />
                        Select DatePart(second, '2009-02-1 18:35:06.523') ------ 6  <br /> <br />
                        Select DatePart(millisecond, '2009-02-1 18:35:06.523') ------ 523  <br /> <br />
               </div> 
               <br /> 

                Datepart function is used to retrieve any part of date and time from a given date. The 'Datepart' function consists of two arguments namely 
                part of the date that you want to retrieve and the date itself. The 'Datepart' function returns an integer that represents date part of
                specified date. The output is shown at the right side of every function above.       
                <br /><br /> 

                <div class="codehighlight">
                     Syntax:<br />
                      DATENAME ( datepart , date )<br /> <br />
                        Example:<br />
                    Select DateName (month, '2013-05-25 18:35:06.523') ------ May <br /> <br />
                    Select DateName (weekday, '2013-05-25 18:35:06.523') ------ Saturday<br /> <br />
                </div> 
                <br /> 

                The 'DateName' function takes two arguments namely part of the date that you want to retrieve and the date itself. This function returns
                 a character string that represents the date part of the specified date.      
               <br /> <br /> 

                <div class="codehighlight">
                      SELECT   DAY('2013-05-28 15:38:09.434') as Day ------ 28<br /> <br />
                    Select MONTH('2013-05-28 15:38:09.434') as Month ------ 5 <br /> <br />
                    Select YEAR('2013-05-28 15:38:09.434') as Year ------ 2013<br /> <br />
                </div> 
                <br /> 

                The above DAY, MONTH, and YEAR functions takes a single date value and return an integer that represents respective portions of the date.
               <br /> <br />             

                <h2 class="subheading">SQL Server Date Time Conversion Functions</h2>
                <br />

                SQL Server uses 'Cast' or 'Convert' functions to format date datatype values into a specific date format. Both these functions
                are used to convert datetime to varchar or string.
                <br /><br />

                <table border="0"><tr valign="bottom" ><td><h2 class="subheading">Some Important Date Formats</h2></td></tr></table>
                         </br> 
                
                           <table border="1" cellpadding="5" width="90%" style="border-color: #086D9C; border-collapse:collapse;">
                                <tr>
                                    <td class= "tableheader">Format</td>
                                    <td class= "tableheader">SQL Query</td>
                                    <td class= "tableheader">Output</td>
                                </tr>
                                  <tr>
                                    <td class="tablerows">Mon DD YYYY HH:MI </td>
                                    <td class="tablerows">SELECT CONVERT(VARCHAR(20), GETDATE(), 100)</td>
                                    <td class="tablerows">May 28 2013 3:23PM </td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">MM/DD/YY</td>
                                    <td class="tablerows">SELECT CONVERT(VARCHAR(8), GETDATE(), 1) AS [MM/DD/YY]</td>
                                    <td class="tablerows">05/28/13</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">YY.MM.DD</td>
                                    <td class="tablerows">SELECT CONVERT(VARCHAR(8), GETDATE(), 2) AS [YY.MM.DD]</td>
                                    <td class="tablerows">13.05.28</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">DD/MM/YY</td>
                                    <td class="tablerows">SELECT CONVERT(VARCHAR(8), GETDATE(), 3) AS [DD/MM/YY]</td>
                                    <td class="tablerows">28/05/13</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">DD.MM.YY</td>
                                    <td class="tablerows">SELECT CONVERT(VARCHAR(8), GETDATE(), 4) AS [DD.MM.YY]</td>
                                    <td class="tablerows">28.05.13</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">MM-DD-YY</td>
                                    <td class="tablerows">SELECT CONVERT(VARCHAR(8), GETDATE(), 10) AS [MM-DD-YY]</td>
                                    <td class="tablerows">05-28-13</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">MM/DD/YYYY</td>
                                    <td class="tablerows">SELECT CONVERT(VARCHAR(10), GETDATE(), 101) AS [MM/DD/YYYY]</td>
                                    <td class="tablerows">05/28/2013</td>
                                </tr>                               
                                
                                <tr>
                                    <td class="tablerows">DD/MM/YYYY</td>
                                    <td class="tablerows">SELECT CONVERT(VARCHAR(10), GETDATE(), 103) AS [DD/MM/YYYY]</td>
                                    <td class="tablerows">28/05/2013</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">Mon DD YYYY HH:MI:SS:MMM</td>
                                    <td class="tablerows">SELECT CONVERT(VARCHAR(26), GETDATE(), 109)</td>
                                    <td class="tablerows">May 28 2013  3:21:50:340PM </td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">HH:MI:SS:MMM(24H)</td>
                                    <td class="tablerows">SELECT CONVERT(VARCHAR(12), GETDATE(), 114) AS [HH:MI:SS:MMM(24H)]</td>
                                    <td class="tablerows">15:28:54:770</td>
                                </tr>
                                
                                 <tr>
                                    <td class="tablerows">YY.MM.DD</td>
                                    <td class="tablerows">SELECT CONVERT(VARCHAR(8), GETDATE(), 2) AS [YY.MM.DD]</td>
                                    <td class="tablerows">13.05.28</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">DD.MM.YYYY</td>
                                    <td class="tablerows">SELECT CONVERT(VARCHAR(10), GETDATE(), 104) AS [DD.MM.YYYY]</td>
                                    <td class="tablerows">28.05.2013</td>
                                </tr>
                            </table>
                            <br /><br />

        </div>  <!-- closing runtext15 -->

        <div class= "topic">
                <div class="Previous"><a class= "topic" href="SQLViews.aspx">« Previous Chapter</a></div>
                <div class="movenext"><a class= "topic" href="SQLNulls.aspx">Next Chapter »</a></div>
        </div>
        <br />
        <%
		    //Bottom Middle 2 AD's    
            Response.Write(objSQLLeftMenu.BottomMiddle2ADs());
		%>			
		</div> <!-- Closing Div for main -->
		
		<div id="rightTutLinks">
        <%
            Response.Write(objSQLLeftMenu.RightMost3Boxes());
        %>
		
        <%
            Response.Write(objSQLLeftMenu.MiddleWideSkyAD());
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

