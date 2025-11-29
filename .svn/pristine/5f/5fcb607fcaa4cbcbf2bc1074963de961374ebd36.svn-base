<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLDatatypes.aspx.cs" Inherits="SQLInteractiveFundas_SQLDatatypes" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html style="height: 100%;" lang="en-US">
<head> 
    <meta http-equiv="content-type" content="text/html; charset=windows-1252">

    <%
        clsSQLFundasMenu objSQLFundasMenu = new clsSQLFundasMenu();
        Response.Write(objSQLFundasMenu.SQLMetaTags());
    %>

    <title> SQL Datatypes </title>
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
        Response.Write(objSQLFundasCommon.FundasTopBanner("http://www.FundasMadeEasy.com/SQLInteractiveFundas/SQLDatatypes.aspx"));        
	%>
	
    <% 
        clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        Response.Write(objSQLLeftMenu.GetTopMenu());
    %>
	
	<div id="page">

		<div style="clear:both;"></div>
		
		<div id="leftTutLinks">
            <%
                Response.Write(objSQLLeftMenu.SQLSimpleInterativeMenus("SQLDatatypes.aspx", ""));
                //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
                Response.Write(objSQLLeftMenu.SQLTutorialLeftMenu("SQLDatatypes.aspx"));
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
            <div class="Previous"><a class= "topic" href="SQLOrderBy.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLJoins.aspx">Next Chapter »</a></div>
            </div>
            <br />

            <h2 class="subheading">SQL Datatypes</h2>

            <br />
            <div class="runtext15">
                  
                &#39;Datatype&#39; is a  attributes or format of the type of data that a column can hold in a table. It is related to objects as well.<br /><br />
                <h2 class="subheading">Datatypes</h2>
                <br />
                The &#39;Datatypes&#39; can be of type integer data, character data, monetary data, date and time data, binary types, unicode strings etc.
               When a particular column is defined as a particular datatype, it means that it will only accept data that follows certain characteristics
               pertaining to that datatype. In SQL Server, The datatypes are classified into the following: <br />               
               
                  <ul>
                    <li> Number types</li> 
                     <li>Character strings</li>
                     <li> Unicode strings</li> 
                     <li>Date types</li> 
                     <li>Binary types</li> 
                     <li>Other data types</li>                     
                    </ul>
                            
                 <h2 class="subheading">The Data Types</h2>
                  <br />                   
                        
                
                           <table border="1" cellpadding="5" width="100%" style="border-color: #086D9C; border-collapse:collapse;">
                                <tr>
                                    <td class= "tableheader" width="15%">Data Type</td>
                                    <td class= "tableheader" width="15%">From</td>
                                    <td class= "tableheader" width="15%">To</td>
                                    <td class= "tableheader" width="10%">Space</td>
                                    <td class= "tableheader" width="45%">Remarks</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">bit</td>
                                    <td class= "tablerows"> 0</td>
                                    <td class="tablerows">1 </td>
                                    <td class="tablerows">1 to 8 bit columns in same table= 1 byte, 9 to 16 bits = 2 bytes,etc..</td>
                                    <td class= "tablerows">&nbsp; </td>
                                </tr>
                                <tr>
                                    <td class="tablerows">tinyint</td>
                                    <td class= "tablerows"> 0</td>
                                    <td class="tablerows">255 </td>
                                    <td class="tablerows">1 byte</td>
                                    <td class= "tablerows">Whole numbers between the given range</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">smallint</td>
                                     <td class= "tablerows">  -32,768</td>
                                    <td class="tablerows">to 32,767</td>
                                    <td class="tablerows">2 bytes</td>
                                    <td class= "tablerows">Whole numbers between the given range</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">int</td>
                                      <td class= "tablerows"> -2,147, 483,648</td>
                                    <td class="tablerows"> 2,147,483,647</td>
                                    <td class="tablerows">4 bytes</td>
                                    <td class= "tablerows">Whole numbers between the given range</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">bigint</td>
                                     <td class= "tablerows"> -9,223,372, 036, 854,775,808</td>
                                    <td class="tablerows"> 9,223,372,036,854, 775,807 </td>
                                    <td class="tablerows">8 bytes</td>
                                    <td class= "tablerows">Whole numbers between the given range</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">decimal (precision, scale type)</td>
                                    <td class="tablerows">&nbsp; </td>
                                     <td class="tablerows">&nbsp; </td>
                                    <td class="tablerows">5-17 bytes </td>
                                    <td class= "tablerows" >The maximum total number of decimal digits that can be stored, both to the left and to the right
                                     of the decimal point. The precision must be a value from 1 through the maximum precision of 38. The default precision value is 18
                                     The precision expression in the decimal indicates the maximum length of digits that can be stored (both to the left and to the right of the decimal point). Precision has a default value of 18 and ranges from  1 to 38.
                                     The scale expression in the decimal indicates the maximum length of digits stored to the right of the decimal point. Scale has a default value of 0 and ranges from 0 to precision's value.</td>
                                </tr>
                                <tr>
                                   <td class="tablerows">numeric (precision, scale type)</td>
                                    <td class="tablerows">&nbsp; </td>
                                     <td class="tablerows">&nbsp; </td>
                                    <td class="tablerows">5-17 bytes </td>
                                      <td class= "tablerows">The maximum total number of decimal digits that can be stored, both to the left and to the right
                                     of the decimal point. The precision must be a value from 1 through the maximum precision of 38. The default precision value is 18
                                     The precision expression in the decimal indicates the maximum length of digits that can be stored (both to the left and to the right of the decimal point). Precision has a default value of 18 and ranges from  1 to 38.
                                     The scale expression in the decimal indicates the maximum length of digits stored to the right of the decimal point. Scale has a default value of 0 and ranges from 0 to precision's value.</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">smallmoney</td>
                                    <td class="tablerows">-214,748.3648 </td>
                                     <td class="tablerows"> 214,748.3647 </td>
                                    <td class="tablerows">4 bytes</td>
                                     <td class= "tablerows">&nbsp;</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">money</td>
                                    <td class="tablerows"> -922,337,203,685, 477.5808</td>
                                    <td class="tablerows"> 922,337,203,685, 477.5807 </td>
                                    <td class="tablerows">8 bytes</td>
                                    <td class= "tablerows">&nbsp;</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">float</td>
                                    <td class="tablerows">-1.79E + 308</td>
                                    <td class="tablerows">1.79E + 308 </td>
                                    <td class="tablerows">4 bytes when precision is < 25 and 8 bytes when precision > 25. </td>
                                    <td class= "tablerows">Precision is specified from 1 to 53 </td>
                                </tr>
                                <tr>
                                    <td class="tablerows">real</td>
                                    <td class="tablerows">- 3.40E + 38</td>
                                    <td class="tablerows">3.40E + 38</td>
                                    <td class="tablerows">4 bytes  </td>
                                    <td class= "tablerows">Precision is specified from 1 to 53 </td>
                                </tr>                                 
                                  <tr>
                                    <td class="tablerows">char </td>
                                    <td class="tablerows">0 characters</td>
                                    <td class="tablerows"> 8000 characters</td>
                                    <td class="tablerows">storage size is the defined length. </td>
                                    <td class= "tablerows">Character string defined as char (n) where n is the string length  </td>
                                </tr>
                                <tr>
                                    <td class="tablerows">nchar </td>
                                    <td class="tablerows">0 characters</td>
                                    <td class="tablerows"> 4000 characters</td>
                                    <td class="tablerows">storage size is the  defined length. </td>
                                    <td class= "tablerows">Unicode string defined as nchar(n) where n is the string length  </td>
                                </tr>
                                  <tr>
                                    <td class="tablerows">varchar </td>
                                    <td class="tablerows">0 characters</td>
                                    <td class="tablerows"> 8000 characters</td>
                                    <td class="tablerows">storage size is the actual length of the data entered + 2 bytes  </td>
                                    <td class= "tablerows">Character string defined as varchar( n ) where n is the string length  </td>
                                </tr>
                                  <tr>
                                    <td class="tablerows">varchar(max) </td>
                                    <td class="tablerows">0 characters</td>
                                    <td class="tablerows"> 8000 characters</td>
                                    <td class="tablerows">storage size is 2GB  </td>
                                    <td class= "tablerows">Character string defined as varchar( max ). To be used when the size of the column data  varies considerably and the size might exceed 8,000 bytes </td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">nvarchar </td>
                                    <td class="tablerows">0 characters</td>
                                    <td class="tablerows"> 4000 characters</td>
                                    <td class="tablerows">storage size is two times the actual length of the data entered + 2 bytes  </td>
                                    <td class= "tablerows">Unicode string defined as nvarchar( n ) where n is the string length  </td>
                                </tr>
                                <tr>
                                    <td class="tablerows">nvarchar(max) </td>
                                    <td class="tablerows">0 characters</td>
                                    <td class="tablerows"> 4000 characters</td>
                                    <td class="tablerows">storage size is 2GB  </td>
                                    <td class= "tablerows">Character string defined as nvarchar( max ). To be used when the size of the column data  varies considerably and the size might exceed 8,000 bytes </td>
                                </tr>
                                <tr>
                                    <td class="tablerows">text </td>
                                    <td class="tablerows">0 characters</td>
                                    <td class="tablerows"> 2,147,483,647 characters</td>
                                    <td class="tablerows">storage size is number of characters +  4 bytes </td>
                                    <td class= "tablerows"> Do not use this as it is getting phased out in future versions of SQL Server. Use varchar(max) instead</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">ntext</td>
                                    <td class="tablerows">0 characters</td>
                                    <td class="tablerows"> 1,073,741,823 characters</td>
                                    <td class="tablerows">storage size is 2 times the string length entered </td>
                                    <td class= "tablerows"> Do not use this as it is getting phased out in future versions of SQL Server. Use nvarchar(max) instead</td>
                                </tr>
                                  <tr>
                                    <td class="tablerows">image</td>
                                    <td class="tablerows">0 bytes</td>
                                    <td class="tablerows"> 2,147,483,647  bytes</td>
                                    <td class="tablerows">&nbsp; </td>
                                    <td class= "tablerows"> Do not use this as it is getting phased out in future versions of SQL Server. Use varbinary(max) instead</td>
                                </tr>
                                  <tr>
                                    <td class="tablerows">binary</td>
                                    <td class="tablerows">0 bytes</td>
                                    <td class="tablerows">8000 bytes</td>
                                    <td class="tablerows">Storage size is the length defined </td>
                                    <td class= "tablerows">Defined as binary( n ) where n is the length defined in bytes.</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">varbinary</td>
                                    <td class="tablerows">0 bytes</td>
                                    <td class="tablerows">8000 bytes</td>
                                    <td class="tablerows">Storage size is the length defined </td>
                                    <td class= "tablerows">Defined as binary( n ) where n is the length defined in bytes.</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">Smalldatetime </td>
                                    <td class="tablerows">1900-01-01 00:00</td>
                                    <td class="tablerows">2079-06-06 23:59</td>
                                    <td class="tablerows">4 bytes  </td>
                                    <td class= "tablerows">Accuracy is one minute </td>
                                </tr>
                                <tr>
                                    <td class="tablerows">datetime </td>
                                    <td class="tablerows">January 1, 1753 00:00:00</td>
                                    <td class="tablerows"> December 31, 9999 23:59:59</td>
                                    <td class="tablerows">8 bytes  </td>
                                    <td class= "tablerows">Accuracy is 007 seconds </td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">datetime2 </td>
                                    <td class="tablerows">0001-01-01 00:00:00</td>
                                    <td class="tablerows"> 9999-12-31 23:59:59</td>
                                    <td class="tablerows">6 bytes  </td>
                                    <td class= "tablerows">Accuracy is 100 nanoseconds </td>
                                </tr>
                                <tr>
                                    <td class="tablerows">date </td>
                                    <td class="tablerows">0001-01-01</td>
                                    <td class="tablerows"> 9999-12-31 </td>
                                    <td class="tablerows">3 bytes  </td>
                                    <td class= "tablerows">Accuracy is one day </td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">time </td>
                                    <td class="tablerows">00:00:00.0000000</td>
                                    <td class="tablerows">23:59:59.9999999 </td>
                                    <td class="tablerows">5 bytes  </td>
                                    <td class= "tablerows">Accuracy is 100 nanoseconds </td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">datetimeoffset </td>
                                    <td class="tablerows">0001-01-01 00:00:00</td>
                                    <td class="tablerows"> 9999-12-31 23:59:59</td>
                                    <td class="tablerows">10 bytes  </td>
                                    <td class= "tablerows">Time zone offset range ia -14:00 through +14:00. Accuracy is 100 nanoseconds. </td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">cursor</td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows"> &nbsp;</td>
                                    <td class= "tablerows">contains a reference to a cursor</td>
                                </tr>
                                  <tr>
                                    <td class="tablerows">sql_variant</td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">&nbsp; </td>
                                    <td class= "tablerows">  various SQL Server-supported data types values can be stored in this data type</td>
                                </tr>
                                <tr>
                                    <td class="tablerows">HierarchyId </td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">&nbsp; </td>
                                    <td class= "tablerows"> can store values that represent nodes in a hierarchy tree.</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">uniqueidentifier  </td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">16 bytes </td>
                                    <td class= "tablerows">It is a unique identifier column holding a GUID string of 32 random characters in blocks separated by hyphens.</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">xml</td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">2 GB </td>
                                    <td class= "tablerows">it helps SQL Server hold XML data in a column.</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">table</td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">&nbsp; </td>
                                    <td class= "tablerows">It can store the resultset of T-SQL statements for processing to be done later. It is used in user defined functions(UDF).</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">geometry</td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">&nbsp; </td>
                                    <td class= "tablerows">It allows you to store planar data about physical locations (distances, vectors, etc..</td>
                                </tr>
                                 <tr>
                                    <td class="tablerows">geography</td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">&nbsp;</td>
                                    <td class="tablerows">&nbsp; </td>
                                    <td class= "tablerows">It allows you to store round earth data such as latitude and longitude coordinates.</td>
                                </tr>
                            </table>
                            </br>
               <br />                           
  <%--                 <div class="codehighlight">
                  
                            <br />
--%>    
    </div>  <!-- closing runtext15 -->

    <div class= "topic">
            <div class="Previous"><a class= "topic" href="SQLOrderBy.aspx">« Previous Chapter</a></div>
            <div class="movenext"><a class= "topic" href="SQLJoins.aspx">Next Chapter »</a></div>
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