using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_HTML_HTMLAnchorTag : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview; string strPath, strHTML;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLAnchorTag.aspx", "HTML");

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
            //txtHtmlAnchorTag.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //    "<a href=" + Convert.ToChar(34) + "http://www.fundasmadeeasy.com/" + Convert.ToChar(34) + ">Home Page</a><br><br>\n\n" +
            //    "<a href=" + Convert.ToChar(34) + "http://www.fundasmadeeasy.com/SQLInteractiveFundas/ADSQL_PracticeSimpleSQL.aspx" + Convert.ToChar(34)
            //        + ">Learn Programmer Level SQL</a>\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLAnchorTagExample1.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlAnchorTag.Text = strHTML;


            //txtHtmlAnchorTagLoad.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //    "<a href=" + Convert.ToChar(34) + "http://www.fundasmadeeasy.com/" + Convert.ToChar(34) +  
            //        "target=" + Convert.ToChar(34) + "_blank" + Convert.ToChar(34) + ">Home Page - <b>Loads in New Window</b></a><br><br>\n\n" +
            //    "<a href=" + Convert.ToChar(34) + "http://www.fundasmadeeasy.com/SQLInteractiveFundas/ADSQL_PracticeSimpleSQL.aspx" + Convert.ToChar(34) +
            //         " target=" + Convert.ToChar(34) + "_self" + Convert.ToChar(34) + ">Learn Programmer Level SQL- <b>Loads in the Current window</b></a><br><br>\n\n" +
            //    "<a href=" + Convert.ToChar(34) + "http://www.fundasmadeeasy.com/AboutUs/ContactUs.aspx" + Convert.ToChar(34) +
            //         " target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">Contact US - <b>Loads in the same window</b></a>\n\n" +
                
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLAnchorTagExample2.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlAnchorTagLoad.Text = strHTML;

            //to close the DB connection from the constructor
            objHtmlPreview.DisposeDBConnection();

            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent()</script>");
        }
    } 

    protected void btnHtmlAnchorTag_Click(object sender, EventArgs e)
    {
        txtHtmlAnchorTagLoad.Text = File.ReadAllText(Server.MapPath("HTMLAnchorTagExample2.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlAnchorTag.Text, "HTMLPreview01", "HTMLAnchorTag1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent1", "<script language='javascript'>RefreshParent1('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLAnchorTag1')</script>");

    }

    protected void btnHtmlAnchorTagLoad_Click(object sender, EventArgs e)
    {
        txtHtmlAnchorTag.Text = File.ReadAllText(Server.MapPath("HTMLAnchorTagExample1.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlAnchorTagLoad.Text, "HTMLPreview01", "HTMLAnchorTag1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent2", "<script language='javascript'>RefreshParent2('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLAnchorTag1')</script>");

    }
}