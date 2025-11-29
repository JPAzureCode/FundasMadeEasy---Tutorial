using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_HTML_HTMLLists : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview; string strPath, strHTML;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLLists.aspx", "HTML");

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
            //txtHtmlUnorderedList.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "\t<ul>\n" +
            //        "\t\t<li>Mango</li>\n" +
            //        "\t\t<li>Apple</li>\n" +
            //        "\t\t<li>Orange</li>\n" +
            //        "\t</ul>\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLListsExample1.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlUnorderedList.Text = strHTML;

            //txtHtmlOrderedList.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "\t<ol>\n" +
            //        "\t\t<li>Book</li>\n" +
            //        "\t\t<li>Pencil</li>\n" +
            //        "\t\t<li>Rubber</li>\n" +
            //        "\t</ol>\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLListsExample2.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlOrderedList.Text = strHTML;

            //txtHtmlDescList.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "\t<dl>\n" +
            //        "\t<dt><b>Database</b></dt>\n" +
            //        "\t<dd>Stores data in organised way.</dd>\n" +
            //        "\t<dt><b>SQL</b></dt>\n" +
            //        "\t<dd>Structred Query Language.</dd>\n" +
            //        "\t</dl>\n\n" +                    
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLListsExample3.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlDescList.Text = strHTML;

            objHtmlPreview.DisposeDBConnection();

            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent();</script>");
        }
    }

    protected void btnHtmlUnorderedList_Click(object sender, EventArgs e)
    {
        txtHtmlOrderedList.Text = File.ReadAllText(Server.MapPath("HTMLListsExample2.html"));
        txtHtmlDescList.Text = File.ReadAllText(Server.MapPath("HTMLListsExample3.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlUnorderedList.Text, "HTMLPreview01", "HTMLList1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent1", "<script language='javascript'>RefreshParent1('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLList1');</script>");

    }

    protected void btnHtmlOrderedList_Click(object sender, EventArgs e)
    {
        txtHtmlUnorderedList.Text = File.ReadAllText(Server.MapPath("HTMLListsExample1.html"));
        txtHtmlDescList.Text = File.ReadAllText(Server.MapPath("HTMLListsExample3.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlOrderedList.Text, "HTMLPreview01", "HTMLList1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent2", "<script language='javascript'>RefreshParent2('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLList1');</script>");

    }

    protected void btnHtmlDescList_Click(object sender, EventArgs e)
    {
        txtHtmlUnorderedList.Text = File.ReadAllText(Server.MapPath("HTMLListsExample1.html"));
        txtHtmlOrderedList.Text = File.ReadAllText(Server.MapPath("HTMLListsExample2.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlDescList.Text, "HTMLPreview01", "HTMLList1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent3", "<script language='javascript'>RefreshParent3('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLList1');</script>");

    }
}