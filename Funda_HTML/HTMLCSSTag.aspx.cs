using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_HTML_HTMLCSSTag : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview; string strPath, strHTML;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLCSSTag.aspx", "HTML");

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
            //txtHtmlCSSInline.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "<p style=" + Convert.ToChar(34) + "color:blue;" + Convert.ToChar(34) + ">Applying CSS Style Sheet</p> \n\n" +
            //        "<div style=" + Convert.ToChar(34) + "color:green;" + Convert.ToChar(34) + ">CSS Style on div Tag</div> \n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLCSSTagExample1.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlCSSInline.Text = strHTML;

            //txtHtmlFontSize.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "<h1 style=" + Convert.ToChar(34) + "font-family:arial;" + Convert.ToChar(34) + ">Heading Text</h1>\n\n" +
            //        "<p style=" + Convert.ToChar(34) + "font-family:verdana;font-size:24px;" + Convert.ToChar(34) + ">paragraph text</p>\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLCSSTagExample2.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlFontSize.Text = strHTML;

            //txtHtmlCSSInternal.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<head>\n" +
            //        "<style type=" + Convert.ToChar(34) + "text/css" + Convert.ToChar(34) + ">\n" +
            //            "\t h1{color:Maroon;}\n" +
            //            "\t p{color:Blue;}\n" +
            //        "</style>\n" +
            //    "</head>\n" +
            //    "<body>\n\n" +
            //        "<h1>Heading Text</h1> \n" +
            //        "<p>Paragraph Text</p> \n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLCSSTagExample3.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlCSSInternal.Text = strHTML;

            //to close the DB connection from the constructor
            objHtmlPreview.DisposeDBConnection();

            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent()</script>");
        }
    }

    protected void btnHtmlCSSInline_Click(object sender, EventArgs e)
    {
        txtHtmlFontSize.Text = File.ReadAllText(Server.MapPath("HTMLCSSTagExample2.html"));
        txtHtmlCSSInternal.Text = File.ReadAllText(Server.MapPath("HTMLCSSTagExample3.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlCSSInline.Text, "HTMLPreview01", "HTMLCSSTag1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent1", "<script language='javascript'>RefreshParent1('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLCSSTag1')</script>");

    }

    protected void btnHtmlFontSize_Click(object sender, EventArgs e)
    {
        txtHtmlCSSInline.Text = File.ReadAllText(Server.MapPath("HTMLCSSTagExample1.html"));
        txtHtmlCSSInternal.Text = File.ReadAllText(Server.MapPath("HTMLCSSTagExample3.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlFontSize.Text, "HTMLPreview01", "HTMLCSSTag1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent2", "<script language='javascript'>RefreshParent2('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLCSSTag1')</script>");

    }

    protected void btnHtmlCSSInternal_Click(object sender, EventArgs e)
    {
        txtHtmlCSSInline.Text = File.ReadAllText(Server.MapPath("HTMLCSSTagExample1.html"));
        txtHtmlFontSize.Text = File.ReadAllText(Server.MapPath("HTMLCSSTagExample2.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlCSSInternal.Text, "HTMLPreview01", "HTMLCSSTag1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent3", "<script language='javascript'>RefreshParent3('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLCSSTag1')</script>");

    }
}