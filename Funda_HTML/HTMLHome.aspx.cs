using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_HTML_HTMLHome : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview;
    protected void Page_Load(object sender, EventArgs e)
    {
       
        //Update Hit Count
        //----------------------------------------------

        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLHome.aspx", "HTML");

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
            //txtHtmlCode.Text = "<!DOCTYPE html>\n" +
            //"<html>\n" +
            //"<head>\n" +
            //    "<title>This is Title</title>\n" +
            //"</head>\n" +
            //"<body>\n\n" +
            //    "<h1>Main Heading</h1> \n\n" +
            //    "<h3>Sub heading</h3> \n\n" +
            //    "<p>This is a paragraph</p> \n\n" +
            //"</body>\n" +
            //"</html>";

            //string strDefaultText = "<html><head><link rel='stylesheet' type='text/css' href='../Styles/ForIframe.css'></head>" + 
            //    "<body><H4> Click the <span class='iframeText'>Execute HTML</span> Button to Preview the HTML.</H4></body></html>";
            //objHtmlPreview.UpdateDefaultHTML("HTMLDefaultValues", "HTMLPreview_one", strDefaultText);
            //objHtmlPreview.UpdateHTMLtoDB(strDefaultText, "HTMLDefaultValues01", "HTMLHome1");

            //to close the DB connection from the constructor
            //objHtmlPreview.DisposeDBConnection();

            string strPath = Server.MapPath("HTMLHomeExample1.html");
            string strLayoutDefaultHTML = File.ReadAllText(strPath);

            txtHtmlCode.Text = strLayoutDefaultHTML;

            //Page.RegisterStartupScript("RefreshParent", "<script language='javascript'>RefreshParent('')</script>");
            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent('')</script>");
        }

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        objHtmlPreview = new clsHTMLPreview();

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlCode.Text, "HTMLPreview01", "HTMLHome1");

        objHtmlPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLHome1')</script>");

    }

}