using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Funda_HTML_SubmittedForm : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        Response.Write("Data Received:<br><br>");

        //Submitted from LoadIframeForm.aspx
        if(Request.Form["txtName"] != null)
        Response.Write("Name : " + Request.Form["txtName"] + "<br>");
        if (Request.Form["txtAge"] != null)
        Response.Write("Age : " + Request.Form["txtAge"] + "<br>");
        if (Request.Form["txtSex"] != null)
        Response.Write("Sex : " + Request.Form["txtSex"] + "<br><br>");

        //Submitted from LoadIframeChkForm.aspx
        if (Request.Form["Subject"] != null)
        {
            string strData = Request.Form["Subject"].ToString();

            string[] arrData = strData.Split(',');

            for (int i = 0; i < arrData.Length; i++)
            {
                Response.Write("Subject" + (i + 1) + " : " + arrData[i].ToString() + "<br>");
            }

            Response.Write("<br>");
        }

        Response.Write("Received data has been shown above. To understand exactly how it is processed in the server, go to ASP.net tutorial");
    }
}