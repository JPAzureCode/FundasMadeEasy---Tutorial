using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_HTML_HTMLIframe : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview; string strPath, strHTML;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLIframe.aspx", "HTML");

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
            //txtHtmlIframeSample.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "<iframe src=" + Convert.ToChar(34) + "IframeDemo.html" + Convert.ToChar(34) + 
            //            " width=" + Convert.ToChar(34) + "200" + Convert.ToChar(34) + " height=" + Convert.ToChar(34) + "150" + Convert.ToChar(34) + "></iframe>\n\n" +
            //        "<p>Shown above is an Iframe example.</p>\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLIframeExample1.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlIframeSample.Text = strHTML;

            //txtHtmlIframeTarget.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "<iframe src=" + Convert.ToChar(34) + "IframeDemo.html" + Convert.ToChar(34) +
            //        " name=" + Convert.ToChar(34) + "iframe_Home" + Convert.ToChar(34) + "></iframe>\n\n" +
            //        "<p><a href=" + Convert.ToChar(34) + "http://www.FundasMadeEasy.com" + Convert.ToChar(34) +
            //        " target=" + Convert.ToChar(34) + "iframe_Home" + Convert.ToChar(34) + ">FundasMadeEasy.com</a></p>\n\n" +
            //        "<p>Click the above link to load the webpage in the Iframe.</p>\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLIframeExample2.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlIframeTarget.Text = strHTML;

            //to close the DB connection from the constructor
            objHtmlPreview.DisposeDBConnection();

            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent();</script>");
        }
    }

    protected void btnHtmlIframeSample_Click(object sender, EventArgs e)
    {
        txtHtmlIframeTarget.Text = File.ReadAllText(Server.MapPath("HTMLIframeExample2.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlIframeSample.Text, "HTMLPreview01", "HTMLIframe1");

        objHtmlPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent1", "<script language='javascript'>RefreshParent1('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLIframe1');</script>");

    }

    protected void btnHtmlIframeTarget_Click(object sender, EventArgs e)
    {
        txtHtmlIframeSample.Text = File.ReadAllText(Server.MapPath("HTMLIframeExample1.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlIframeTarget.Text, "HTMLPreview01", "HTMLIframe1");

        objHtmlPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent2", "<script language='javascript'>RefreshParent2('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLIframe1');</script>");

    }

}