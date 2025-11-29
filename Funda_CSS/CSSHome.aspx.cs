using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Funda_CSS_CSSHome : System.Web.UI.Page
{    
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------

        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("CSSHome.aspx", "CSS");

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

            //string strPath = Server.MapPath("HTMLHomeExample1.html");
            //string strLayoutDefaultHTML = File.ReadAllText(strPath);

            //txtHtmlCode.Text = strLayoutDefaultHTML;

            //Page.RegisterStartupScript("RefreshParent", "<script language='javascript'>RefreshParent('')</script>");
            //Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent('')</script>");
        }

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        //objHtmlPreview = new clsHTMLPreview();

        //objHtmlPreview.UpdateHTMLtoDB(txtHtmlCode.Text, "HTMLPreview01", "HTMLHome1");

        //objHtmlPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLHome1')</script>");

    }

}