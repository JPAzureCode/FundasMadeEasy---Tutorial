using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class HTML_HTMLFonts : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview; string strPath, strHTML;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLFonts.aspx", "HTML");

        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null;
        //-----------------------------------------------------------

        //clsSQLInteractive objSQLInteractive = new clsSQLInteractive();
        //objSQLInteractive.OpenDBConnection("FundMadeEasyData");

        //DataSet DS = objSQLInteractive.GetDataSet("Select * from Order1");
        ////divOrder1TBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);
        //DS.Dispose();

        //objSQLInteractive.DisposeObjects(); objSQLInteractive = null;

        objHtmlPreview = new clsHTMLPreview();

        if (!Page.IsPostBack)
        {
            //txtHtmlFontSize.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "<font size=" + Convert.ToChar(34) + "1" + Convert.ToChar(34) + ">Font size 1</font><br />\n" +
            //        "<font size=" + Convert.ToChar(34) + "2" + Convert.ToChar(34) + ">Font size 2</font><br />\n" +
            //        "<font size=" + Convert.ToChar(34) + "3" + Convert.ToChar(34) + ">Font size 3</font><br />\n" +
            //        "<font size=" + Convert.ToChar(34) + "4" + Convert.ToChar(34) + ">Font size 4</font><br />\n" +
            //        "<font size=" + Convert.ToChar(34) + "5" + Convert.ToChar(34) + ">Font size 5</font><br />\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLFontsExample1.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlFontSize.Text = strHTML;


            //txtHtmlFontFace.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "<font face=" + Convert.ToChar(34) + "Arial" + Convert.ToChar(34) + ">Text in Arial</font><br />\n\n" +
            //        "<font face=" + Convert.ToChar(34) + "Times New Roman" + Convert.ToChar(34) + ">Times New Roman</font><br />\n\n" +
            //        "<font face=" + Convert.ToChar(34) + "Comic sans MS" + Convert.ToChar(34) + ">Comic sans MS</font><br />\n\n" +
            //        "<font face=" + Convert.ToChar(34) + "Bodoni MT Black" + Convert.ToChar(34) + ">Bodoni MT Black</font><br />\n\n" +
            //        //"<font face=" + Convert.ToChar(34) + "Courier New" + Convert.ToChar(34) + ">Text in Courier New</font><br />\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLFontsExample2.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlFontFace.Text = strHTML;

            //txtHtmlFontColor.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "<font color=" + Convert.ToChar(34) + "Green" + Convert.ToChar(34) + ">Green color Text</font><br />\n\n" +
            //        "<font color=" + Convert.ToChar(34) + "#084a8c" + Convert.ToChar(34) + ">Navy Blue color using Hex code</font><br />\n\n" +
            //    //"<font face=" + Convert.ToChar(34) + "Courier New" + Convert.ToChar(34) + ">Text in Courier New</font><br />\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLFontsExample3.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlFontColor.Text = strHTML;

            //to close the DB connection from the constructor
            objHtmlPreview.DisposeDBConnection();

            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent()</script>");
        }
    }

    protected void btnHtmlFontSize_Click(object sender, EventArgs e)
    {
        txtHtmlFontFace.Text = File.ReadAllText(Server.MapPath("HTMLFontsExample2.html"));
        txtHtmlFontColor.Text = File.ReadAllText(Server.MapPath("HTMLFontsExample3.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlFontSize.Text, "HTMLPreview01", "HTMLFont1");

        objHtmlPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent1", "<script language='javascript'>RefreshParent1('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLFont1')</script>");

    }

    protected void btnHtmlFontFace_Click(object sender, EventArgs e)
    {
        txtHtmlFontSize.Text = File.ReadAllText(Server.MapPath("HTMLFontsExample1.html"));
        txtHtmlFontColor.Text = File.ReadAllText(Server.MapPath("HTMLFontsExample3.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlFontFace.Text, "HTMLPreview01", "HTMLFont1");

        objHtmlPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent2", "<script language='javascript'>RefreshParent2('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLFont1')</script>");

    }

    protected void btnHtmlFontColor_Click(object sender, EventArgs e)
    {
        txtHtmlFontSize.Text = File.ReadAllText(Server.MapPath("HTMLFontsExample1.html"));
        txtHtmlFontFace.Text = File.ReadAllText(Server.MapPath("HTMLFontsExample2.html"));
        
        objHtmlPreview.UpdateHTMLtoDB(txtHtmlFontColor.Text, "HTMLPreview01", "HTMLFont1");

        objHtmlPreview.DisposeDBConnection();

        //Default=HTMLDefaultValues01&
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent3", "<script language='javascript'>RefreshParent3('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLFont1')</script>");

    }

}