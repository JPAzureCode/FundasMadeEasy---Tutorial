using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Funda_Javascript_RetrieveJavascript : System.Web.UI.Page
{
    clsHTMLPreview objJavascriptPreview;
    protected void Page_Load(object sender, EventArgs e)
    {

        objJavascriptPreview = new clsHTMLPreview();
        //objHtmlPreview.OpenDBConnection();

        //string strDefaultTBL = Request.QueryString["Default"].ToString();
        string strHTMLTBL = Request.QueryString["TBL"].ToString();
        string strColumnName = Request.QueryString["Field"].ToString();

        string strHTMLData = objJavascriptPreview.RetrieveHTMLfromDB(strHTMLTBL, strColumnName);

        Response.Write(strHTMLData);

        objJavascriptPreview.DisposeDBConnection();
    }

}