using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_Javascript_JavascriptFunctions : System.Web.UI.Page
{
    clsHTMLPreview objJavascriptPreview;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------

        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("JavascriptFunctions.aspx", "Javascript");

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
            //objHtmlPreview.DisposeDBConnection();

            string strPath = Server.MapPath("JavascriptFunctionsEx1.html");
            string strLayoutDefaultHTML = File.ReadAllText(strPath);

            txtJavascriptCode.Text = strLayoutDefaultHTML;

            strPath = Server.MapPath("JavascriptFunctionsEx2.html");
            strLayoutDefaultHTML = File.ReadAllText(strPath);

            txtJavascriptFunction.Text = strLayoutDefaultHTML;

            //Page.RegisterStartupScript("RefreshParent", "<script language='javascript'>RefreshParent('')</script>");
            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent()</script>");
        }

    } 

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        objJavascriptPreview.UpdateHTMLtoDB(txtJavascriptCode.Text, "JavascriptPreview01", "JavascriptFunction1");

        objJavascriptPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent1", "<script language='javascript'>RefreshParent1('RetrieveJavascript.aspx?TBL=JavascriptPreview01&Field=JavascriptFunction1')</script>");

    }

    protected void btnJavascriptFunction_Click(object sender, EventArgs e)
    {

        objJavascriptPreview.UpdateHTMLtoDB(txtJavascriptFunction.Text, "JavascriptPreview01", "JavascriptFunction1");

        objJavascriptPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent2", "<script language='javascript'>RefreshParent2('RetrieveJavascript.aspx?TBL=JavascriptPreview01&Field=JavascriptFunction1')</script>");

    }

}