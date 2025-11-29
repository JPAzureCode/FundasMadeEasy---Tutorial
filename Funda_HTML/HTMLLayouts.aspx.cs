using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_HTML_HTMLLayouts : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLLayouts.aspx", "HTML");

        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null;
        //-----------------------------------------------------------


        if (!Page.IsPostBack)
        {
            string strPath = Server.MapPath("LayoutDefaultHTML.html");
            string strLayoutDefaultHTML = File.ReadAllText(strPath);

            divLayout.InnerHtml = "<pre>" + Server.HtmlEncode(strLayoutDefaultHTML) + "</pre>";

            strPath = Server.MapPath("LayoutDefaultTableHTML.html");
            strLayoutDefaultHTML = File.ReadAllText(strPath);

            divTableLayout.InnerHtml = "<pre>" + Server.HtmlEncode(strLayoutDefaultHTML) + "</pre>";                        

        }
    }

    protected void btnEditHTMLSource_Click(object sender, EventArgs e)
    {
        Response.Redirect("HTMLCheckLayout.aspx");
    }

    protected void btnEditTableLayout_Click(object sender, EventArgs e)
    {
        Response.Redirect("HTMLCheckTableLayout.aspx");
    }
}