using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_Javascript_JavascriptIntroduction : System.Web.UI.Page
{
    clsHTMLPreview objJavascriptPreview;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------

        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("JavascriptIntroduction.aspx", "Javascript");

        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null;
        //-----------------------------------------------------------

        objJavascriptPreview = new clsHTMLPreview();

        if (!Page.IsPostBack)
        {

            //to close the DB connection from the constructor
            objJavascriptPreview.DisposeDBConnection();

            string strPath = Server.MapPath("JavascriptIntroductionEx1.html");
            string strJavascriptCode = File.ReadAllText(strPath);

            txtJavascriptCode.Text = strJavascriptCode;

            strPath = Server.MapPath("JavascriptIntroductionEx2.html");
            strJavascriptCode = File.ReadAllText(strPath);

            txtJavaScriptEvent1.Text = strJavascriptCode;

            strPath = Server.MapPath("JavascriptIntroductionEx3.html");
            strJavascriptCode = File.ReadAllText(strPath);

            txtJavaScriptEvent2.Text = strJavascriptCode;

            strPath = Server.MapPath("JavascriptIntroductionEx4.html");
            strJavascriptCode = File.ReadAllText(strPath);

            txtJavascriptStyle.Text = strJavascriptCode;
            
            //Page.RegisterStartupScript("RefreshParent", "<script language='javascript'>RefreshParent('')</script>");
            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent()</script>");
        }

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        objJavascriptPreview.UpdateHTMLtoDB(txtJavascriptCode.Text, "JavascriptPreview01", "JavascriptIntro1");

        objJavascriptPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent1('RetrieveJavascript.aspx?TBL=JavascriptPreview01&Field=JavascriptIntro1')</script>");

    }

    protected void btnJavascriptEvents1_Click(object sender, EventArgs e)
    {

        objJavascriptPreview.UpdateHTMLtoDB(txtJavaScriptEvent1.Text, "JavascriptPreview01", "JavascriptIntro1");

        objJavascriptPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent2('RetrieveJavascript.aspx?TBL=JavascriptPreview01&Field=JavascriptIntro1')</script>");

    }

    protected void btnJavascriptEvents2_Click(object sender, EventArgs e)
    {

        objJavascriptPreview.UpdateHTMLtoDB(txtJavaScriptEvent2.Text, "JavascriptPreview01", "JavascriptIntro1");

        objJavascriptPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent3('RetrieveJavascript.aspx?TBL=JavascriptPreview01&Field=JavascriptIntro1')</script>");

    }

    protected void btnJavascriptStyle_Click(object sender, EventArgs e)
    {

        objJavascriptPreview.UpdateHTMLtoDB(txtJavascriptStyle.Text, "JavascriptPreview01", "JavascriptIntro1");

        objJavascriptPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent4('RetrieveJavascript.aspx?TBL=JavascriptPreview01&Field=JavascriptIntro1')</script>");

    }

}