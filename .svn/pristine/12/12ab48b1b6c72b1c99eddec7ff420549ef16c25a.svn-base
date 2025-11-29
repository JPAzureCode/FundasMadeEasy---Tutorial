using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_HTML_HTMLJavascript : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview; string strPath, strHTML;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLJavascript.aspx", "HTML");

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
            strPath = Server.MapPath("HTMLJavascriptExample1.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlJavascript.Text = strHTML;

            strPath = Server.MapPath("HTMLJavascriptExample2.html");
            strHTML = File.ReadAllText(strPath);

            txtJavascriptEvent.Text = strHTML;

            strPath = Server.MapPath("HTMLJavascriptExample3.html");
            strHTML = File.ReadAllText(strPath);

            txtHTMLJavaScriptNoScript.Text = strHTML;

            //to close the DB connection from the constructor
            objHtmlPreview.DisposeDBConnection();

            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent();</script>");
        }
    }  

    protected void btnHtmlJavascript_Click(object sender, EventArgs e)
    {
        txtJavascriptEvent.Text = File.ReadAllText(Server.MapPath("HTMLJavascriptExample2.html"));
        txtHTMLJavaScriptNoScript.Text = File.ReadAllText(Server.MapPath("HTMLJavascriptExample3.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlJavascript.Text, "HTMLPreview01", "HTMLJavascript1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent1", "<script language='javascript'>RefreshParent1('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLJavascript1');</script>");

    }

    protected void btnHTMLJavascriptEvent_Click(object sender, EventArgs e)
    {
        txtHtmlJavascript.Text = File.ReadAllText(Server.MapPath("HTMLJavascriptExample1.html"));
        txtHTMLJavaScriptNoScript.Text = File.ReadAllText(Server.MapPath("HTMLJavascriptExample3.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtJavascriptEvent.Text, "HTMLPreview01", "HTMLJavascript1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent1", "<script language='javascript'>RefreshParent2('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLJavascript1');</script>");

    }

    protected void btnHTMLJavaScriptNoScript_Click(object sender, EventArgs e)
    {
        txtHtmlJavascript.Text = File.ReadAllText(Server.MapPath("HTMLJavascriptExample1.html"));
        txtJavascriptEvent.Text = File.ReadAllText(Server.MapPath("HTMLJavascriptExample2.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHTMLJavaScriptNoScript.Text, "HTMLPreview01", "HTMLJavascript1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent1", "<script language='javascript'>RefreshParent3('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLJavascript1');</script>");

    }

}