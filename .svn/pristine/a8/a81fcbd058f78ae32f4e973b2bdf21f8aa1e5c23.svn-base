using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class HTML_HTMLImages : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview; string strPath, strHTML;
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLImages.aspx", "HTML");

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
            //txtImageHtml.Text = "<!DOCTYPE html>\n" +
            //"<html>\n" +
            //"<body>\n\n" +
            //        "<img src=" + Convert.ToChar(34) + "FundaLogo.jpg" + Convert.ToChar(34) +
            //            " width=" + Convert.ToChar(34) + "182" + Convert.ToChar(34) +
            //            " height=" + Convert.ToChar(34) + "112" + Convert.ToChar(34) + 
            //            "  border=" + Convert.ToChar(34) + "1" + Convert.ToChar(34) + " > \n\n" +
            //            " <hr> \n\n" +
            //        "<img src=" + Convert.ToChar(34) + "FundaLogo.jpg" + Convert.ToChar(34) +
            //            " width=" + Convert.ToChar(34) + "25%" + Convert.ToChar(34) +
            //            " height=" + Convert.ToChar(34) + "25%" + Convert.ToChar(34) + 
            //            "  border=" + Convert.ToChar(34) + "1" + Convert.ToChar(34) + "> \n\n" +
            // "</body>\n" +
            //"</html>";

            strPath = Server.MapPath("HTMLImagesExample1.html");
            strHTML = File.ReadAllText(strPath);

            txtImageHtml.Text = strHTML;

            //txtImageAlign.Text = "<!DOCTYPE html>\n" +
            //"<html>\n" +
            //"<body>\n\n" +
            //        "<b>Image aligned Right:</b>\n" +
            //        "<img src=" + Convert.ToChar(34) + "Funda_Smiley.jpg" + Convert.ToChar(34) +
            //            " width=" + Convert.ToChar(34) + "53" + Convert.ToChar(34) +
            //            " height=" + Convert.ToChar(34) + "43" + Convert.ToChar(34) + 
            //            " align=" + Convert.ToChar(34) + "right" + Convert.ToChar(34) + "> \n\n" +
            //            " <br><br><hr> \n\n" +
            //        "<b>Image aligned left:</b>\n" +
            //        "<img src=" + Convert.ToChar(34) + "Funda_Smiley.jpg" + Convert.ToChar(34) +
            //            " width=" + Convert.ToChar(34) + "53" + Convert.ToChar(34) +
            //            " height=" + Convert.ToChar(34) + "43" + Convert.ToChar(34) + 
            //            " align=" + Convert.ToChar(34) + "left" + Convert.ToChar(34) + "> \n\n" +
            //                //" title=" + Convert.ToChar(34) + "Funda Logo" + Convert.ToChar(34) + "> \n\n" +
            //"</body>\n" +
            //"</html>";

            strPath = Server.MapPath("HTMLImagesExample2.html");
            strHTML = File.ReadAllText(strPath);

            txtImageAlign.Text = strHTML;

            //to close the DB connection from the constructor
            objHtmlPreview.DisposeDBConnection();

            //Page.RegisterStartupScript("RefreshParent", "<script language='javascript'>RefreshParent()</script>");
            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent();</script>");
        }       
    }

    protected void btnImageSubmit_Click(object sender, EventArgs e)
    {
        txtImageAlign.Text = File.ReadAllText(Server.MapPath("HTMLImagesExample2.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtImageHtml.Text, "HTMLPreview01", "HTMLImage1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent1", "<script language='javascript'>RefreshParent1('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLImage1');</script>");

    }

    protected void btnImageAlign_Click(object sender, EventArgs e)
    {
        txtImageHtml.Text = File.ReadAllText(Server.MapPath("HTMLImagesExample1.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtImageAlign.Text, "HTMLPreview01", "HTMLImage1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent2", "<script language='javascript'>RefreshParent2('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLImage1');</script>");

    }
}