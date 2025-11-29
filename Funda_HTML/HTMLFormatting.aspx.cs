using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class HTML_HTMLFormatting : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview; string strPath, strtHTML;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLFormatting.aspx", "HTML");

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
            //txtFormatHtmlCode.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //            "<p><i>Text to show italic</i></p> \n" +
            //            "<p><b>Text to show bold</b></p> \n" +
            //            "<p><strong>Text to show strong</strong></p> \n" +
            //            "<p><em>Text to show emphasized</em></p> \n" +
            //            "<p><center>Text to show in the center</center></p> \n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLFormattingExample1.html");
            strtHTML = File.ReadAllText(strPath);

            txtFormatHtmlCode.Text = strtHTML;

            //txtHeadingFormat.Text  = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //            "<h1>First Heading</h1> \n" +
            //            "<h2>Second Heading</h2>\n" +
            //            "<h3>Third Heading</h3>\n" +
            //            "<h4>Fourth Heading</h4>\n" +
            //            "<h5>Fifth Heading</h5>\n" +
            //            "<h6>Sixth Heading</h6>\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLFormattingExample2.html");
            strtHTML = File.ReadAllText(strPath);

            txtHeadingFormat.Text = strtHTML;

            //txtParagraphFormat.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //            "<p>First Paragraph</p> \n" +
            //            "<p align=" + Convert.ToChar(34) + "left" + Convert.ToChar(34) + ">Second Paragraph</p>\n" +
            //            "<p align=" + Convert.ToChar(34) + "center" + Convert.ToChar(34) + ">Third Paragraph</p>\n" +
            //            "<p align=" + Convert.ToChar(34) + "right" + Convert.ToChar(34) + ">Third Paragraph</p>\n" +
            //            "<p>This is the first sentence.<br> This is the second sentence.</p>\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLFormattingExample3.html");
            strtHTML = File.ReadAllText(strPath);

            txtParagraphFormat.Text = strtHTML;


            //to close the DB connection from the constructor
            objHtmlPreview.DisposeDBConnection();

            //Page.RegisterStartupScript("RefreshParent", "<script language='javascript'>RefreshParent()</script>");
            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent()</script>");
        }
    }

    protected void btnFormatSubmit_Click(object sender, EventArgs e)
    {

        txtHeadingFormat.Text = File.ReadAllText(Server.MapPath("HTMLFormattingExample2.html"));
        txtParagraphFormat.Text = File.ReadAllText(Server.MapPath("HTMLFormattingExample3.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtFormatHtmlCode.Text, "HTMLPreview01", "HTMLFormat1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent1", "<script language='javascript'>RefreshParent1('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLFormat1')</script>");

    }

    protected void btnHeadingSubmit_Click(object sender, EventArgs e)
    {

        txtFormatHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLFormattingExample1.html"));
        txtParagraphFormat.Text = File.ReadAllText(Server.MapPath("HTMLFormattingExample3.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHeadingFormat.Text, "HTMLPreview01", "HTMLFormat1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent2", "<script language='javascript'>RefreshParent2('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLFormat1')</script>");

    }

    protected void btnParagraphSubmit_Click(object sender, EventArgs e)
    {
        txtFormatHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLFormattingExample1.html"));
        txtHeadingFormat.Text = File.ReadAllText(Server.MapPath("HTMLFormattingExample2.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtParagraphFormat.Text, "HTMLPreview01", "HTMLFormat1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent3", "<script language='javascript'>RefreshParent3('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLFormat1')</script>");

    }

}