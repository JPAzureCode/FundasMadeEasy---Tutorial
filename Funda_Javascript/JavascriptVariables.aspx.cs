using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_Javascript_JavascriptVariables : System.Web.UI.Page
{
    clsHTMLPreview objJavascriptPreview;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------

        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("JavascriptVariables.aspx", "Javascript");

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

            //to close the DB connection from the constructor
            //objHtmlPreview.DisposeDBConnection();

            string strPath = Server.MapPath("JavascriptVariablesExample1.html");
            string strLayoutDefaultHTML = File.ReadAllText(strPath);

            txtJavascriptCode.Text = strLayoutDefaultHTML;

            //Page.RegisterStartupScript("RefreshParent", "<script language='javascript'>RefreshParent('')</script>");
            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent('')</script>");
        }

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        objJavascriptPreview = new clsHTMLPreview();

        objJavascriptPreview.UpdateHTMLtoDB(txtJavascriptCode.Text, "JavascriptPreview01", "JavascriptVariable1");

        objJavascriptPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent('RetrieveJavascript.aspx?TBL=JavascriptPreview01&Field=JavascriptVariable1')</script>");

    }
}