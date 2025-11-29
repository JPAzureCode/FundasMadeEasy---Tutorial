using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_HTML_HTMLComment : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview; string strPath, strHTML;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLComment.aspx", "HTML");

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
            //txtHtmlComment.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "<p>This sentence is visible in the Internet Browsers.</p>\n\n" +
            //        "<!-- <p>This sentence is Commented and NOT visible in the Internet Browsers.</p> -->\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLCommentExample1.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlComment.Text = strHTML;

            //to close the DB connection from the constructor
            //objHtmlPreview.DisposeDBConnection();

            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent('');</script>");
        }
    }

    protected void btnHtmlComment_Click(object sender, EventArgs e)
    {
        objHtmlPreview = new clsHTMLPreview();

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlComment.Text, "HTMLPreview01", "HTMLComment1");

        objHtmlPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLComment1');</script>");

    }
}