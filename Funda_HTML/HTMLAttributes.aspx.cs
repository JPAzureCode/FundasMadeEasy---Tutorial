using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class HTML_HTMLAttributes : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLAttributes.aspx", "HTML");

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
            //txtFontHtmlCode.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "<p><font face=" + Convert.ToChar(34) + "arial" + Convert.ToChar(34) + " color=" + Convert.ToChar(34) + "blue" + Convert.ToChar(34) + ">" +
            //        "This is a Test</font></p> \n\n" +
            //        "<p><font face=" + Convert.ToChar(34) + "arial" + Convert.ToChar(34) + " color=" + Convert.ToChar(34) + "green" + Convert.ToChar(34) + ">" +
            //        "This is a Test</font></p> \n\n" +
            //    "</body>\n" +
            //    "</html>";

            //to close the DB connection from the constructor
            //objHtmlPreview.DisposeDBConnection();

            string strPath = Server.MapPath("HTMLAttributeExample1.html");
            string strLayoutDefaultHTML = File.ReadAllText(strPath);

            txtFontHtmlCode.Text = strLayoutDefaultHTML;


            //Page.RegisterStartupScript("RefreshParent", "<script language='javascript'>RefreshParent('')</script>");
            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent('')</script>");
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        objHtmlPreview = new clsHTMLPreview();

        objHtmlPreview.UpdateHTMLtoDB(txtFontHtmlCode.Text, "HTMLPreview01", "HTMLAttributes1");

        objHtmlPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLAttributes1')</script>");

    }

}