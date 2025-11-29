<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DivToggle.aspx.cs" Inherits="DivToggle" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style >
    a.topnav:link,a.topnav:visited {color:Black;text-decoration:none;font-weight:bold;}
    a.topnav:hover,a.topnav:active {color:#ff4800;text-decoration:none;font-weight:bold;}

    </style>
    <script type="text/javascript">
    <!--
        var divObject;
        var intCount = 0;
        function toggle_visibility(divID, tdID) {
            var e = document.getElementById(divID);
            var td = document.getElementById(tdID);

            if (divObject != e) {
                if (e.style.display == 'block') {
                    e.style.display = 'none';
                    td.style.display = 'none';
                    intCount = 1;
                }
                else {
                    e.style.display = 'block';
                    td.style.display = 'block';
                    intCount = 0;
                }
            }

            if (divObject == e && intCount == 0) {
                e.style.display = 'none'; intCount = 1; td.style.display = 'none';

            }
            else if (divObject == e && intCount == 1) {
                e.style.display = 'block'; intCount = 0; td.style.display = 'block';
            }

            divObject = e;

            ChangeImg();
        }

        function MakeInVisible() {

            var e1 = document.getElementById('block1');
            e1.style.display = 'none';

            var e2 = document.getElementById('block2');
            e2.style.display = 'none';

            var e3 = document.getElementById('block3');
            e3.style.display = 'none';

            var e11 = document.getElementById('td1');
            e11.style.display = 'none';

            var e22 = document.getElementById('td2');
            e22.style.display = 'none';

            var e33 = document.getElementById('td3');
            e33.style.display = 'none';


            ChangeImg();
        }

        function MakeOneVisible() {

            var e1 = document.getElementById('block1');
            e1.style.display = 'block';

            var e2 = document.getElementById('block2');
            e2.style.display = 'none';

            var e3 = document.getElementById('block3');
            e3.style.display = 'none';

            var e11 = document.getElementById('td1');
            e11.style.display = 'block';

            var e22 = document.getElementById('td2');
            e22.style.display = 'none';

            var e33 = document.getElementById('td3');
            e33.style.display = 'none';
          
            ChangeImg();

        }

        function ChangeImg() {

            var Img1 = document.getElementById('Image1');

            var Img2 = document.getElementById('Image2');

            var Img3 = document.getElementById('Image3');

            var e1 = document.getElementById('block1');
            if (e1.style.display == 'none')
                Img1.src = "Img/LeftArrow.jpg";
            else
                Img1.src = "Img/DownArrow.jpg";

            var e2 = document.getElementById('block2');
            if (e2.style.display == 'none')
                Img2.src = "Img/LeftArrow.jpg";
            else
                Img2.src = "Img/DownArrow.jpg";

            var e3 = document.getElementById('block3');
            if (e3.style.display == 'none')
                Img3.src = "Img/LeftArrow.jpg";
            else
                Img3.src = "Img/DownArrow.jpg";
        }

        //MakeInVisible();
    //-->
    </script>

</head>
<body onload="javascript:MakeOneVisible();">
    <form id="form1" runat="server">
    <div>
    <table border="0">
        <tr>            
            <td valign="top" colspan="2">
                <asp:Image ID="Image1" runat="server" ImageUrl="Img/DownArrow.jpg" />
            <a href="javascript:MakeInVisible();toggle_visibility('block1','td1');" class="topnav"> SQL Basic</a>
            
            </td>
        </tr>
        <tr> 
            <td id="td1">&nbsp;&nbsp;</td>
            <td>
                <div id="block1">
                    <a href="htmlpage.html">SQL 1</a><br />
		            <a href="http://www.google.com">SQL 2</a><br />
		            <a href="http://www.google.com">SQL 3</a><br />
		            <a href="http://www.google.com">SQL 4</a> <br />                                      
                </div>
            </td>
        </tr><tr>
            <td valign="top" colspan="2">
            <asp:Image ID="Image2" runat="server" ImageUrl="Img/DownArrow.jpg" />
            <a href="javascript:MakeInVisible();toggle_visibility('block2','td2');" class="topnav"> SQL Medium</a>
            </td>
        </tr>
        <tr> 
            <td id="td2">&nbsp;&nbsp;</td>
            <td>
                <div id="block2">
                    <a href="http://www.google.com">SQL 5</a> <br />  
		            <a href="http://www.google.com">SQL 6</a> <br />  
		            <a href="http://www.google.com">SQL 7</a> <br />  
		            <a href="http://www.google.com">SQL 8</a> <br />        
                </div>
            </td>
        </tr><tr>
            <td valign="top" colspan="2">
            <asp:Image ID="Image3" runat="server" ImageUrl="Img/DownArrow.jpg" />
            <a href="javascript:MakeInVisible();toggle_visibility('block3','td3');" class="topnav"> SQL Advanced</a>
            </td>
        </tr>
        <tr> 
            <td id="td3">&nbsp;&nbsp;</td>
            <td>
                <div id="block3">
                    <a href="http://www.google.com">SQL 9</a> <br />  
		            <a href="http://www.google.com">SQL 10</a> <br />  
		            <a href="http://www.google.com">SQL 11</a> <br />  
		            <a href="http://www.google.com">SQL 12</a> <br />         
                </div>
            </td>
        </tr>
    </table> 
    
          
                            
    </div>
    </form>
</body>
</html>
