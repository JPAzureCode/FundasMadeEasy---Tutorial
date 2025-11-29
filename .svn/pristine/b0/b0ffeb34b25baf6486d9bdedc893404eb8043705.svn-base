using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;


public partial class SampleCode : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //Button2_Click();

        string strEmailBody = "<html>" +
                                "<title>Activate Your SQL Fundas Account</title>" +
                                "<head></head>" +
                                "<body>" +

                                "<table style='border:1px solid #ccc;width:400px' cellpadding='0'>" +
                                "<tbody>" +
                                "<tr>" +
                                "<td style='background:#eee;background-image:-ms-linear-gradient(bottom,#ddd 0%,#fff 100%);background-image:-moz-linear-gradient(bottom,#ddd 0%,#fff 100%);background-image:-o-linear-gradient(bottom,#ddd 0%,#fff 100%);background-image:-webkit-linear-gradient(bottom,#ddd 0%,#fff 100%);background-image:linear-gradient(to top,#ddd 0%,#fff 100%);vertical-align:middle;display:block' height='70' valign='middle' width='100%' align='center'>" +
                                "<span style='color:#0000FF;display:block;font-family:Calibri,Arial Narrow,verdana,Arial,sans-serif;font-size:24px;font-style:normal;margin:0;min-height:70px;line-height:70px;font-weight:bold;text-align:center;vertical-align:top;width:100%'>" +
                                "Activate Your SQL Fundas Account" +
                                "</span>" +
                                "</td>" +
                                "</tr>" +
                                "<tr> " +
                                "<td style='color:#35201d;font-family:Calibri,Arial Narrow,verdana,Arial,sans-serif;font-size:12px;font-weight:normal;padding:20px 15px'>" +
                                "<p style='line-height:25px'> Hi,</p>" +
                                "<p style='line-height:25px'>Click on the Activate Button to Enable Your SQL Fundas Account.</p>" +
                                "<br /><br />" +

                                "<p style='background:#3c860b;border:0;width:135px;text-align:center; font-weight:bold;line-height:18px'>" +
                                "<a href='http://www.FundasMadeEasy.com/ActivateByURL.aspx?ActCode=123123'" + " >" +
                                "<font style='text-decoration:none' size='3' color='white'> Activate </font></a></p> " + "<br /><br />" +

                                "<p style='line-height:25px'>Here are your details. Keep it safe.</p>" +
                                "<table style='border:1px solid #ccc;width:400px;margin:10px 0;font-family:Arial,sans-serif;font-size:12px;font-weight:normal;text-align:center;color:#35201d' cellpadding='5' cellspacing='0'>" +
                                "<tr style='background-color:#eee'>" +
                                "<td style='font-weight:bold; border:1px solid #ccc'>Your Login ID: </td>" +
                                "<td style='border:1px solid #ccc'>" +

                                 "vikram@mail.com" + "<br />" + "</td>" +
                                "</tr>" +
                                "<tbody>" +
                                "<tr>" +
                                "<td style='font-weight:bold; border:1px solid #ccc'>Password:</td>" +
                                "<td style='border:1px solid #ccc'>" +

                                 "Pwd123123" + "<br /><br />" +
                                "</td>" +
                                "</tr>" +
                                "</tbody>" +
                                "</table>" +
                                "<p></p> " +
                                "<p><b>Note:</b>" +
                                "<br>If You are not able to activate. Use the URL shown below and Activate." + "<br /><br />" + "The Activation Code:" +
                                
                                "<font size='2' color='blue'>" +

                                "123123" + "<br /><br />" + "</font>" +
                                "</p>" +
                                "<p> URL:   <a href='http://www.FundasMadeEasy.com/ActivateAccount.aspx' target='blank'>http://www.FundasMadeEasy.com/ActivateAccount.aspx</a><br><br>" +
                                "</p>" +
                                "<p></p>" +
                                "</td>" +
                                "</tr>" +
                                "</tbody>" +
                                "</table>" +
                                "</body>" +
                                "</html>";

        Response.Write(strEmailBody);
    }

    protected void Button2_Click()
    {
        string[] Arr = new string[184];

        Arr[0] = "Afghanistan";
        Arr[1] = "Albania";
        Arr[2] = "Algeria";
        Arr[3] = "Andorra";
        Arr[4] = "Angola";
        Arr[5] = "Argentina";
        Arr[6] = "Armenia";
        Arr[7] = "Australia";
        Arr[8] = "Austria";
        Arr[9] = "Azerbaijan";
        Arr[10] = "Bahamas";
        Arr[11] = "Bahrain";
        Arr[12] = "Bangladesh";
        Arr[13] = "Barbados";
        Arr[14] = "Belarus";
        Arr[15] = "Belgium";
        Arr[16] = "Belize";
        Arr[17] = "Benin";
        Arr[18] = "Bhutan";
        Arr[19] = "Bolivia";
        Arr[20] = "Bosnia";
        Arr[21] = "Herzegovin";
        Arr[22] = "Botswana";
        Arr[23] = "Brazil";
        Arr[24] = "Brunei";
        Arr[25] = "Bulgaria";
        Arr[26] = "Burkina Fa";
        Arr[27] = "Burundi";
        Arr[28] = "Cambodia";
        Arr[29] = "Cameroon";
        Arr[30] = "Canada";
        Arr[31] = "Cape Verde";
        Arr[32] = "African Re";
        Arr[33] = "Chad";
        Arr[34] = "Chile";
        Arr[35] = "China";
        Arr[36] = "Colombia";
        Arr[37] = "Comoros";
        Arr[38] = "Congo";
        Arr[39] = "Cook Islan";
        Arr[40] = "Costa Rica";
        Arr[41] = "C&#244;ted Ivoi";
        Arr[42] = "Croatia";
        Arr[43] = "Cuba";
        Arr[44] = "Cyprus";
        Arr[45] = "Republic";
        Arr[46] = "Czech Republic";
        Arr[47] = "Denmark";
        Arr[48] = "Djibouti";
        Arr[49] = "Dominica";
        Arr[50] = "Dominican";
        Arr[51] = "Ecuador";
        Arr[52] = "Egypt";
        Arr[53] = "ElSalvador";
        Arr[54] = "Equatorial";
        Arr[55] = "Eritrea";
        Arr[56] = "Estonia";
        Arr[57] = "Ethiopia";
        Arr[58] = "Fiji";
        Arr[59] = "Finland";
        Arr[60] = "France";
        Arr[61] = "Gabon";
        Arr[62] = "Gambia";
        Arr[63] = "Georgia";
        Arr[64] = "Germany";
        Arr[65] = "Ghana";
        Arr[66] = "Greece";
        Arr[67] = "Grenada";
        Arr[68] = "Guatemala";
        Arr[69] = "Guinea";
        Arr[70] = "Guinea-Bis";
        Arr[71] = "Guyana";
        Arr[72] = "Haiti";
        Arr[73] = "Honduras";
        Arr[74] = "Hungary";
        Arr[75] = "Iceland";
        Arr[76] = "India";
        Arr[77] = "Indonesia";
        Arr[78] = "Iran";
        Arr[79] = "Iraq";
        Arr[80] = "Ireland";
        Arr[81] = "Israel";
        Arr[82] = "Italy";
        Arr[83] = "Jamaica";
        Arr[84] = "Japan";
        Arr[85] = "Jordan";
        Arr[86] = "Kazakhstan";
        Arr[87] = "Kenya";
        Arr[88] = "Kiribati";
        Arr[89] = "Kuwait";
        Arr[90] = "Kyrgyzstan";
        Arr[91] = "Latvia";
        Arr[92] = "Lebanon";
        Arr[93] = "Lesotho";
        Arr[94] = "Liberia";
        Arr[95] = "Libyan Ara";
        Arr[96] = "Lithuania";
        Arr[97] = "Luxembourg";
        Arr[98] = "Madagascar";
        Arr[99] = "Malawi";
        Arr[100] = "Malaysia";
        Arr[101] = "Maldives";
        Arr[102] = "Mali";
        Arr[103] = "Malta";
        Arr[104] = "Marshall I";
        Arr[105] = "Mauritania";
        Arr[106] = "Mauritius";
        Arr[107] = "Mexico";
        Arr[108] = "Micronesia";
        Arr[109] = "Monaco";
        Arr[110] = "Mongolia";
        Arr[111] = "Morocco";
        Arr[112] = "Mozambique";
        Arr[113] = "Myanmar";
        Arr[114] = "Namibia";
        Arr[115] = "Nauru";
        Arr[116] = "Nepal";
        Arr[117] = "Netherland";
        Arr[118] = "New Zealan";
        Arr[119] = "Nicaragua";
        Arr[120] = "Niger";
        Arr[121] = "Nigeria";
        Arr[122] = "Niue";
        Arr[123] = "Norway";
        Arr[124] = "Oman";
        Arr[125] = "Pakistan";
        Arr[126] = "Palau";
        Arr[127] = "Panama";
        Arr[128] = "Papua Guin";
        Arr[129] = "Paraguay";
        Arr[130] = "Peru";
        Arr[131] = "Philippine";
        Arr[132] = "Poland";
        Arr[133] = "Portugal";
        Arr[134] = "Qatar";
        Arr[135] = "Republic o";
        Arr[136] = "Rep of Mol";
        Arr[137] = "Romania";
        Arr[138] = "Russian FE";
        Arr[139] = "Rwanda";
        Arr[140] = "Saint Luci";
        Arr[141] = "Samoa";
        Arr[142] = "San Marino";
        Arr[143] = "Saudi Arab";
        Arr[144] = "Senegal";
        Arr[145] = "Serbia";
        Arr[146] = "Seychelles";
        Arr[147] = "Sierra Leo";
        Arr[148] = "Singapore";
        Arr[149] = "Slovakia";
        Arr[150] = "Slovenia";
        Arr[151] = "Solomon Is";
        Arr[152] = "Somalia";
        Arr[153] = "South Africa";
        Arr[154] = "Spain";
        Arr[155] = "Sri Lanka";
        Arr[156] = "Sudan";
        Arr[157] = "Suriname";
        Arr[158] = "Switzerland";
        Arr[159] = "Sweden";
        Arr[160] = "Switzerlan";
        Arr[161] = "Syrian Ara";
        Arr[162] = "Tajikistan";
        Arr[163] = "Thailand";
        Arr[164] = "Togo";
        Arr[165] = "Tonga";
        Arr[166] = "Trinidad";
        Arr[167] = "Tunisia";
        Arr[168] = "Turkey";
        Arr[169] = "Turkmenist";
        Arr[170] = "Tuvalu";
        Arr[171] = "Uganda";
        Arr[172] = "Ukraine";
        Arr[173] = "UAE";
        Arr[174] = "USA";
        Arr[175] = "United Kingdom";
        Arr[176] = "Uruguay";
        Arr[177] = "Uzbekistan";
        Arr[178] = "Vanuatu";
        Arr[179] = "Venezuela";
        Arr[180] = "Vietnam";
        Arr[181] = "Yemen";
        Arr[182] = "Zambia";
        Arr[183] = "Zimbabwe";

        string ConStr="";
         ConStr = ConfigurationSettings.AppSettings["ConStrSQL"].ToString();

        SqlConnection Conn = new SqlConnection(ConStr);

        Conn.Open();

        //SqlConnection con = new SqlConnection("Data Source=JJayaprakash-PC;Initial Catalog=EasySolutionDB;User ID=sa;Password=A");
        //con.Open();

        //SqlCommand cmd = new SqlCommand();
        //cmd.Connection = Conn;

        //for (int i = 0; i < Arr.Length; i++)
        //{
        //    cmd.CommandText = "Insert into Country values('" + Arr[i].ToString() + "')";
        //    cmd.ExecuteNonQuery();

        //}

        //cmd.Dispose();

        //Response.Write("Completed Inserting Data into Country Table");
    }
}