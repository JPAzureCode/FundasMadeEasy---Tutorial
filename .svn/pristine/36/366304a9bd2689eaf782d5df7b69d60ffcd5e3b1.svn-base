<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SQLExample.aspx.cs" Inherits="SQLExample" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>        
    <link href="~/Styles/Site.css" rel="stylesheet" type="text/css" />
</head>
<body >
    <form id="form1" runat="server">
    <div class="runtext14">
        SQL Tutorial
    </div>
    <br />
    <div class="runtext15">
        When the Page Loads it Creates an Employee Table in the Database.<br />
        You can learn SQL DML Statements "Insert", "Update", "Select" and "Delete".</br>
        <br />

        Here all the operations are done on the same Table Employee.<br />
        You are expected to copy and paste the SQL Statements and the result you can see in the Grid Below,<br />
        the Text Area You have copied the SQL Statements.<br />
        <br />

        You can Execute only the "Insert", "Update", "Select" and "Delete", statements. <br />
        <br />
        If You are looking to learn Programmer level SQL, Just Register and login to have an Innovative Learning Experience.<br /><br />
        <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
    </div><br />
    <div>
        <table border="0" cellspacing="5">
            <tr>
                <td width="15%" class="runtext15"><b>Insert Statement</b></td>
                <td width="85%">&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="runtext15"><pre>Insert into <%= Session["strTBLName"].ToString() %> (EmployeeID, FirstName, LastName, DateOfBirth, Qualification,Country) 
               values  ('Emp001','Smith','Jhon','2-Apr-1987','Bachelors of Engg','USA');</pre></td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="runtext15"><pre>Insert into <%= Session["strTBLName"].ToString() %> (EmployeeID, FirstName, LastName, DateOfBirth, Qualification,Country) 
               values  ('Emp002','George','Simpson','4-Mar-1989','Bachelors of science','USA');</pre></td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="runtext15"><pre>Insert into <%= Session["strTBLName"].ToString() %> (EmployeeID, FirstName, LastName, DateOfBirth, Qualification,Country) 
               values  ('Emp003','Arnold','Roger','7-Jun-1991','Bachelors of science','India');</pre></td>
            </tr>
            <tr>
                <td valign="top" class="runtext15"><b>Execute</b></td>
                <td>                
                    <asp:TextBox ID="txtSQLInsert" runat="server" TextMode="MultiLine" Columns="90" 
                        Rows="10"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>
                    <asp:Button ID="btnSubmit" runat="server" Text="Submit" class="inputbox"
                        onclick="btnSubmit_Click" /> &nbsp;&nbsp;&nbsp;&nbsp;
                    </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>
                    <asp:GridView ID="GridViewSQLinsert" runat="server" AutoGenerateColumns="False">
                        <Columns>
                            <asp:BoundField DataField="EmployeeID" HeaderText="EmployeeID" >
                            <ItemStyle HorizontalAlign="Center" Width="50px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="FirstName" HeaderText="First Name" >
                            <ItemStyle HorizontalAlign="Center" Width="100px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="LastName" HeaderText="Last Name" >
                            <ItemStyle HorizontalAlign="Center" Width="100px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="DateOfBirth" HeaderText="Date Of Birth" >
                            <ItemStyle Width="100px" HorizontalAlign="Center" />
                            </asp:BoundField>
                            <asp:BoundField DataField="Qualification" HeaderText="Qualification" >
                            <ItemStyle Width="150px" HorizontalAlign="Center" />
                            </asp:BoundField>
                            <asp:BoundField DataField="Country" HeaderText="Country" >
                            <ItemStyle Width="100px" HorizontalAlign="Center" />
                            </asp:BoundField>
                        </Columns>

                    </asp:GridView>  </td>
            </tr>
        </table>

        <table border="0" cellspacing="5">
            <tr>
                <td width="15%" class="runtext15"><b>Update Statement</b></td>
                <td width="85%">&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="runtext15"> <pre> Update <%= Session["strTBLName"].ToString() %>  set FirstName='Danny', LastName='Brown', DateofBirth='3-Feb-1992'
                                where EmployeeID = 'Emp001';
                 </pre> </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="runtext15"> <pre> Update <%= Session["strTBLName"].ToString() %>  set FirstName='James', LastName='Robert', DateofBirth='3-Jan-1996'
                                where EmployeeID = 'Emp002';
                 </pre> </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="runtext15"> <pre> Update <%= Session["strTBLName"].ToString() %>  set FirstName='Roger', LastName='Moore', DateofBirth='3-Feb-1994'
                                where EmployeeID = 'Emp003';
                 </pre> </td>
            </tr>
            <tr>
                <td valign="top" class="runtext15"><b>Execute</b></td>
                <td>                
                    <asp:TextBox ID="txtSQLUpdate" runat="server" TextMode="MultiLine" Columns="90"   class="inputbox"
                        Rows="10"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>
                    <asp:Button ID="btnSubmitData" runat="server" Text="Submit" onclick="btnSubmitData_Click"
                         /> &nbsp;&nbsp;&nbsp;&nbsp;
                    </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>
                    <asp:GridView ID="GridViewSQLUpdate" runat="server" AutoGenerateColumns="False">
                        <Columns>
                            <asp:BoundField DataField="EmployeeID" HeaderText="EmployeeID" >
                            <ItemStyle HorizontalAlign="Center" Width="50px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="FirstName" HeaderText="First Name" >
                            <ItemStyle HorizontalAlign="Center" Width="100px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="LastName" HeaderText="Last Name" >
                            <ItemStyle HorizontalAlign="Center" Width="100px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="DateOfBirth" HeaderText="Date Of Birth" >
                            <ItemStyle Width="100px" HorizontalAlign="Center" />
                            </asp:BoundField>
                            <asp:BoundField DataField="Qualification" HeaderText="Qualification" >
                            <ItemStyle Width="150px" HorizontalAlign="Center" />
                            </asp:BoundField>
                            <asp:BoundField DataField="Country" HeaderText="Country" >
                            <ItemStyle Width="100px" HorizontalAlign="Center" />
                            </asp:BoundField>
                        </Columns>

                    </asp:GridView>  </td>
            </tr>
        </table>

        <table border="0" cellspacing="5">
            <tr>
                <td width="15%" class="runtext15"><b>Select Statement</b></td>
                <td width="85%">&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td  class="runtext15"> To retrieve all the Data from Table.<br />
                
                <pre> Select * from <%= Session["strTBLName"].ToString() %> ;
                 </pre> </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td  class="runtext15"> Retrieve Employee with Name James Robert<br />
                 <pre> Select * from <%= Session["strTBLName"].ToString() %>  where FirstName='James' and LastName='Robert';
                 </pre> </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td  class="runtext15"> Retrieve Employee who are born in the year 1994 and later.
                
                <pre>Select * from <%= Session["strTBLName"].ToString() %> 
                     where YEAR(DateOfBirth) >= 1994;
                 </pre> </td>
            </tr>
            <tr>
                <td valign="top" class="runtext15"><b>Execute</b></td>
                <td class="runtext15">                
                    <asp:TextBox ID="txtSQLSelect" runat="server" TextMode="MultiLine" Columns="90" class="inputbox"
                        Rows="10"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>
                    <asp:Button ID="BtnSubmitForSelect" runat="server" Text="Submit" onclick="BtnSubmitForSelect_Click"
                         /> &nbsp;&nbsp;&nbsp;&nbsp;
                    </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>
                    <asp:GridView ID="GridViewSQLSelect" runat="server" AutoGenerateColumns="False">
                        <Columns>
                            <asp:BoundField DataField="EmployeeID" HeaderText="EmployeeID" >
                            <ItemStyle HorizontalAlign="Center" Width="50px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="FirstName" HeaderText="First Name" >
                            <ItemStyle HorizontalAlign="Center" Width="100px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="LastName" HeaderText="Last Name" >
                            <ItemStyle HorizontalAlign="Center" Width="100px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="DateOfBirth" HeaderText="Date Of Birth" >
                            <ItemStyle Width="100px" HorizontalAlign="Center" />
                            </asp:BoundField>
                            <asp:BoundField DataField="Qualification" HeaderText="Qualification" >
                            <ItemStyle Width="150px" HorizontalAlign="Center" />
                            </asp:BoundField>
                            <asp:BoundField DataField="Country" HeaderText="Country" >
                            <ItemStyle Width="100px" HorizontalAlign="Center" />
                            </asp:BoundField>
                        </Columns>

                    </asp:GridView>  </td>
            </tr>
        </table>


         <table border="0" cellspacing="5">
            <tr>
                <td width="15%" class="runtext15"><b>Delete Statement</b></td>
                <td width="85%">&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="runtext15"> Delete Employee With EmployeeID "Emp002".<br />
                
                <pre> Delete from <%= Session["strTBLName"].ToString() %>  where EmployeeID = 'Emp002';
                 </pre> </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="runtext15"> Delete all Employees from Employee Table<br />
                 <pre> Delete from <%= Session["strTBLName"].ToString() %> ;
                 </pre> </td>
            </tr>
            <tr>
                <td valign="top" class="runtext15"><b>Execute</b></td>
                <td>                
                    <asp:TextBox ID="txtSQLDelete" runat="server" TextMode="MultiLine" Columns="90" class="inputbox" 
                        Rows="10"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>
                    <asp:Button ID="btnForDelete" runat="server" Text="Submit" onclick="btnForDelete_Click" 
                         /> &nbsp;&nbsp;&nbsp;&nbsp;
                    </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>
                    <asp:GridView ID="GridViewSQLDelete" runat="server" AutoGenerateColumns="False">
                        <Columns>
                            <asp:BoundField DataField="EmployeeID" HeaderText="EmployeeID" >
                            <ItemStyle HorizontalAlign="Center" Width="50px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="FirstName" HeaderText="First Name" >
                            <ItemStyle HorizontalAlign="Center" Width="100px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="LastName" HeaderText="Last Name" >
                            <ItemStyle HorizontalAlign="Center" Width="100px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="DateOfBirth" HeaderText="Date Of Birth" >
                            <ItemStyle Width="100px" HorizontalAlign="Center" />
                            </asp:BoundField>
                            <asp:BoundField DataField="Qualification" HeaderText="Qualification" >
                            <ItemStyle Width="150px" HorizontalAlign="Center" />
                            </asp:BoundField>
                            <asp:BoundField DataField="Country" HeaderText="Country" >
                            <ItemStyle Width="100px" HorizontalAlign="Center" />
                            </asp:BoundField>
                        </Columns>

                    </asp:GridView>  </td>
            </tr>
        </table>
    </div>


    </form>
</body>
</html>>
