using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_HTML_HTMLCheckTableLayout : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview;
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLCheckTableLayout.aspx", "HTML");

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
            string strPath = Server.MapPath("LayoutDefaultTableHTML.html");
            string strLayoutDefaultHTML = File.ReadAllText(strPath);

            textareaHTMLCode.Text = strLayoutDefaultHTML;

            //objHtmlPreview.DisposeDBConnection();

            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent('LayoutDefaultTableHTML.html');</script>");

        }
    }

    protected void btnExecuteHTML_Click(object sender, EventArgs e)
    {
        objHtmlPreview = new clsHTMLPreview();

        objHtmlPreview.UpdateHTMLtoDB(textareaHTMLCode.Text, "HTMLPreview01", "HTMLLayoutCheck1", 5000);

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLLayoutCheck1');</script>");

    }
}