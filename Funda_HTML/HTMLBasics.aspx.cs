using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_HTML_HTMLBasics : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview; string strPath, strHTML;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------

        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLBasics.aspx", "HTML");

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
            //txtHeadingHtmlCode.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //            "<h1>First Heading</h1> \n" +
            //            "<h2>Second Heading</h2>\n" +
            //            "<h3>Third Heading</h3>\n" +
            //            "<h4>Fourth Heading</h4>\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLBasicsHeadingExample1.html");
            strHTML = File.ReadAllText(strPath);

            txtHeadingHtmlCode.Text = strHTML;

            //string strDefaultText = "<html><head><link rel='stylesheet' type='text/css' href='../Styles/ForIframe.css'></head>" +
            //    "<body><H4> Click the <span class='iframeText'>Execute HTML</span> Button to Preview the HTML.</H4></body></html>";
            
            //objHtmlPreview.UpdateHTMLtoDB(strDefaultText, "HTMLDefaultValues01", "HTMLBasic1");

            //txtParagraphHtmlCode.Text = "<!DOCTYPE html>\n" +
            //"<html>\n" +
            //"<body>\n\n" +
            //        "<p>This is First Paragraph</p>\n" +
            //        "<p>This is Second Paragraph</p>\n" +
            //        "<p>This is Third Paragraph</p>\n\n" +                    
            //"</body>\n" +
            //"</html>";

            strPath = Server.MapPath("HTMLBasicsParaExample2.html");
            strHTML = File.ReadAllText(strPath);

            txtParagraphHtmlCode.Text = strHTML;

            //strDefaultText = "<html><head><link rel='stylesheet' type='text/css' href='../Styles/ForIframe.css'></head>" +
            //    "<body><H4> Click the <span class='iframeText'>Execute HTML</span> Button to Preview the HTML.</H4></body></html>";

            //objHtmlPreview.UpdateHTMLtoDB(strDefaultText, "HTMLDefaultValues01", "HTMLBasic2");

            //txtLinksHtmlCode.Text = "<!DOCTYPE html>\n" +
            //"<html>\n" +
            //"<body>\n\n" +
            //        "<a href="  + Convert.ToChar(34) + "http://www.FundasMadeEasy.com"  + Convert.ToChar(34) + ">Link to Website</a>\n\n" +
            //"</body>\n" +
            //"</html>";

            strPath = Server.MapPath("HTMLBasicsLinksExample4.html");
            strHTML = File.ReadAllText(strPath);

            txtLinksHtmlCode.Text = strHTML;

            //strDefaultText = "<html><head><link rel='stylesheet' type='text/css' href='../Styles/ForIframe.css'></head>" +
            //    "<body><H4> Click the <span class='iframeText'>Execute HTML</span> Button to Preview the HTML.</H4></body></html>";

            //objHtmlPreview.UpdateHTMLtoDB(strDefaultText, "HTMLDefaultValues01", "HTMLBasic3");            

            //txtImagesHtmlCode.Text = "<!DOCTYPE html>\n" +
            //"<html>\n" +
            //"<body>\n\n" +
            //        "<img src="  + Convert.ToChar(34) + "FundaLogo.jpg"  + Convert.ToChar(34) + 
            //            " width="  + Convert.ToChar(34) + "182"  + Convert.ToChar(34) +
            //            " height=" + Convert.ToChar(34) + "112" + Convert.ToChar(34) + "> \n\n" +
            //"</body>\n" +
            //"</html>";

            strPath = Server.MapPath("HTMLBasicsImagesExample5.html");
            strHTML = File.ReadAllText(strPath);

            txtImagesHtmlCode.Text = strHTML;

            //strDefaultText = "<html><head><link rel='stylesheet' type='text/css' href='../Styles/ForIframe.css'></head>" +
            //    "<body><H4> Click the <span class='iframeText'>Execute HTML</span> Button to Preview the HTML.</H4></body></html>";

            //objHtmlPreview.UpdateHTMLtoDB(strDefaultText, "HTMLDefaultValues01", "HTMLBasic4");

            //<div style="font-size: 18px"> This is testing <div> Tag.</div>
            //txtDivHtmlCode.Text = "<!DOCTYPE html>\n" +
            //"<html>\n" +
            //"<body>\n\n" +
            //        "<div style=" + Convert.ToChar(34) + "font-size: 10px" + Convert.ToChar(34) + "> " +
            //        "This is testing div Tag.</div> \n\n" +
            //        "<div style=" + Convert.ToChar(34) + "font-size: 14px" + Convert.ToChar(34) + "> " +
            //        "This is testing div Tag.</div> \n\n" +
            //        "<div style=" + Convert.ToChar(34) + "font-size: 24px" + Convert.ToChar(34) + "> " +
            //        "This is testing div Tag.</div> \n\n" +
            //"</body>\n" +
            //"</html>";

            strPath = Server.MapPath("HTMLBasicsDivExample3.html");
            strHTML = File.ReadAllText(strPath);

            txtDivHtmlCode.Text = strHTML;

            //strDefaultText = "<html><head><link rel='stylesheet' type='text/css' href='../Styles/ForIframe.css'></head>" +
            //    "<body><H4> Click the <span class='iframeText'>Execute HTML</span> Button to Preview the HTML.</H4></body></html>";

            //objHtmlPreview.UpdateHTMLtoDB(strDefaultText, "HTMLDefaultValues01", "HTMLBasic4");

            //to close the DB connection from the constructor
            objHtmlPreview.DisposeDBConnection();
            
            //Page.RegisterStartupScript("RefreshParent", "<script language='javascript'>RefreshParent()</script>");
            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent()</script>");

        }

    }

    protected void btnHeadingSubmit_Click(object sender, EventArgs e)
    {
        txtParagraphHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsParaExample2.html"));
        txtDivHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsDivExample3.html"));
        txtLinksHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsLinksExample4.html"));
        txtImagesHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsImagesExample5.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHeadingHtmlCode.Text, "HTMLPreview01", "HTMLBasic1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent1", "<script language='javascript'>RefreshParent1('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLBasic1')</script>");


    }

    protected void btnParagraphSubmit_Click(object sender, EventArgs e)
    {
        txtHeadingHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsHeadingExample1.html"));
        txtDivHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsDivExample3.html"));
        txtLinksHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsLinksExample4.html"));
        txtImagesHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsImagesExample5.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtParagraphHtmlCode.Text, "HTMLPreview01", "HTMLBasic1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent2", "<script language='javascript'>RefreshParent2('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLBasic1')</script>");

    }


    protected void btnDivSubmit_Click(object sender, EventArgs e)
    {
        txtHeadingHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsHeadingExample1.html"));
        txtParagraphHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsParaExample2.html"));
        txtLinksHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsLinksExample4.html"));
        txtImagesHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsImagesExample5.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtDivHtmlCode.Text, "HTMLPreview01", "HTMLBasic1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent3", "<script language='javascript'>RefreshParent3('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLBasic1')</script>");

    }

    protected void btnLinksSubmit_Click(object sender, EventArgs e)
    {
        txtHeadingHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsHeadingExample1.html"));
        txtParagraphHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsParaExample2.html"));
        txtDivHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsDivExample3.html"));
        txtImagesHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsImagesExample5.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtLinksHtmlCode.Text, "HTMLPreview01", "HTMLBasic1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent4", "<script language='javascript'>RefreshParent4('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLBasic1')</script>");

    }

    protected void btnImagesSubmit_Click(object sender, EventArgs e)
    {
        txtHeadingHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsHeadingExample1.html"));
        txtParagraphHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsParaExample2.html"));
        txtDivHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsDivExample3.html"));
        txtLinksHtmlCode.Text = File.ReadAllText(Server.MapPath("HTMLBasicsLinksExample4.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtImagesHtmlCode.Text, "HTMLPreview01", "HTMLBasic1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent5", "<script language='javascript'>RefreshParent5('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLBasic1')</script>");

    }

}