using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_HTML_HTMLHeadTag : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview; string strPath, strHTML;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLHeadTag.aspx", "HTML");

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
            //txtHtmlBaseTag.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<head>\n" +
            //        "<base href=" + Convert.ToChar(34) + "http://www.FundasMadeEasy.com/" + Convert.ToChar(34) + " />\n" +
            //        //"<base href=" + Convert.ToChar(34) + "http://localhost/FundasMadeEasy%20%20-%20Tutorial/" + Convert.ToChar(34) + " />\n" +
                    
            //    "</head>\n" +
            //    "<body>\n\n" +
            //        "<img src=" + Convert.ToChar(34) + "Funda-Images/FundaLogo.jpg" + Convert.ToChar(34) + " /> \n\n" +                    
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLHeadTagExample1.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlBaseTag.Text = strHTML;


            //txtHtmlStyle.Text = "<!DOCTYPE html>\n" +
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

            strPath = Server.MapPath("HTMLHeadTagExample2.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlStyle.Text = strHTML;


            //txtHtmlScript.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +                
            //    "<body>\n\n" +
            //        "<script type=" + Convert.ToChar(34) + "text/javascript" + Convert.ToChar(34) + "> \n" +
            //        "document.write(" + Convert.ToChar(34) + "Hello World" + Convert.ToChar(34) + ")\n" +
            //        "</script> \n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLHeadTagExample3.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlScript.Text = strHTML;

            //to close the DB connection from the constructor
            objHtmlPreview.DisposeDBConnection();

            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent()</script>");
        }
    }
    
    protected void btnHtmlBaseTag_Click(object sender, EventArgs e)
    {
        txtHtmlStyle.Text = File.ReadAllText(Server.MapPath("HTMLHeadTagExample2.html"));
        txtHtmlScript.Text = File.ReadAllText(Server.MapPath("HTMLHeadTagExample3.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlBaseTag.Text, "HTMLPreview01", "HTMLHeadTag1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent1", "<script language='javascript'>RefreshParent1('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLHeadTag1')</script>");

    }

    protected void btnHtmlStyle_Click(object sender, EventArgs e)
    {
        txtHtmlBaseTag.Text = File.ReadAllText(Server.MapPath("HTMLHeadTagExample1.html"));
        txtHtmlScript.Text = File.ReadAllText(Server.MapPath("HTMLHeadTagExample3.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlStyle.Text, "HTMLPreview01", "HTMLHeadTag1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent2", "<script language='javascript'>RefreshParent2('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLHeadTag1')</script>");

    }

    protected void btnHtmlScript_Click(object sender, EventArgs e)
    {
        txtHtmlBaseTag.Text = File.ReadAllText(Server.MapPath("HTMLHeadTagExample1.html"));
        txtHtmlStyle.Text = File.ReadAllText(Server.MapPath("HTMLHeadTagExample2.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlScript.Text, "HTMLPreview01", "HTMLHeadTag1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent3", "<script language='javascript'>RefreshParent3('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLHeadTag1')</script>");

    }
}