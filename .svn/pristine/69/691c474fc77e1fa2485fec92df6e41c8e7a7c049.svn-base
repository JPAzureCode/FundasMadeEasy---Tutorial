using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Funda_HTML_HTMLImageLink : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLImageLink.aspx", "HTML");

        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null;
        //-----------------------------------------------------------

        objHtmlPreview = new clsHTMLPreview();

        if (!Page.IsPostBack)
        {
            txtHtmlComment.Text = "<!DOCTYPE html>\n" +
                "<html>\n" +
                "<body>\n\n" +
                    "<p>This sentence is visible in the Internet Browsers.</p>\n\n" +
                    "<!-- <p>This sentence is Commented and NOT visible in the Internet Browsers.</p> -->\n\n" +
                "</body>\n" +
                "</html>";

            objHtmlPreview.DisposeDBConnection();

            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent('')</script>");
        }
    }

    protected void btnHtmlComment_Click(object sender, EventArgs e)
    {
        objHtmlPreview.UpdateHTMLtoDB(txtHtmlComment.Text, "HTMLPreview01", "HTMLComment1");

        objHtmlPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLComment1')</script>");

    }
}