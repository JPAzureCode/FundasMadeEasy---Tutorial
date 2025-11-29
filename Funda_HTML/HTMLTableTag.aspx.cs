using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.IO;

public partial class Funda_HTML_HTMLTableTag : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview; string strPath, strHTML;
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("HTMLTableTag.aspx", "HTML");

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
            //txtHtmlTableTag.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "<table border=" + Convert.ToChar(34) + "1" + Convert.ToChar(34) + ">\n" +
            //        "<tr>\n" +
            //        "<th>Product</th>\n" +
            //        "<th>Price</th>\n" +
            //        "</tr>\n" +
            //        "<tr>\n" +
            //        "<td>Watch</td>\n" +
            //        "<td>35.00</td>\n" +
            //        "</tr>\n" +
            //        "<tr>\n" +
            //        "<td>Laptop</td>\n" +
            //        "<td>250.00</td>\n" +
            //        "</tr>\n" +
            //        "</table>\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLTableTagExample1.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlTableTag.Text = strHTML;
            
            //txtHtmlTableColspan.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "<table border=" + Convert.ToChar(34) + "1" + Convert.ToChar(34) + ">\n" +
            //        "<tr>\n" +
            //        "<th>Product</th>\n" +
            //        "<th>Price</th>\n" +
            //        "</tr>\n" +
            //        "<tr>\n" +
            //        "<td>Watch</td>\n" +
            //        "<td>35.00</td>\n" +
            //        "</tr>\n" +
            //        "<tr>\n" +
            //        "<td>Laptop</td>\n" +
            //        "<td>250.00</td>\n" +
            //        "</tr>\n" +
            //        "<tr>\n" +
            //        "<td colspan=" + Convert.ToChar(34) + "2" + Convert.ToChar(34) + ">Total Amount: " +
            //        "285.00</td>\n" +
            //        "</tr>\n" +
            //        "</table>\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLTableTagExample2.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlTableColspan.Text = strHTML;

            //txtHtmlTableRowspan.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "<table border=" + Convert.ToChar(34) + "1" + Convert.ToChar(34) + ">\n" +
            //        "<tr>\n" +
            //        "<td rowspan=" + Convert.ToChar(34) + "3" + Convert.ToChar(34) + ">Computer Utilities</td>" +
            //        "<td>Product</td>\n" +
            //        "<td>Price</td>\n" +
            //        "</tr>\n" +
            //        "<tr>\n" +
            //        "<td>DVD Player</td>\n" +
            //        "<td>20.00</td>\n" +
            //        "</tr>\n" +
            //        "<tr>\n" +
            //        "<td>Mouse</td>\n" +
            //        "<td>10.00</td>\n" +
            //        "</tr>\n" +
            //        "</table>\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLTableTagExample3.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlTableRowspan.Text = strHTML;

            //txtHtmlTableTagAttributes.Text = "<!DOCTYPE html>\n" +
            //    "<html>\n" +
            //    "<body>\n\n" +
            //        "<table  width=" + Convert.ToChar(34) + "60%" + Convert.ToChar(34) + 
            //                " border=" + Convert.ToChar(34) + "1" + Convert.ToChar(34) + 
            //                " align=" + Convert.ToChar(34) + "center" + Convert.ToChar(34) + ">\n" +
            //        "<tr>\n" +
            //        "<th width=" + Convert.ToChar(34) + "70%" + Convert.ToChar(34) + 
            //                " align=" + Convert.ToChar(34) + "left" + Convert.ToChar(34) + ">Product</th>\n" +
            //        "<th width=" + Convert.ToChar(34) + "30%" + Convert.ToChar(34) + 
            //                " align=" + Convert.ToChar(34) + "center" + Convert.ToChar(34) + ">Price</th>\n" +
            //        "</tr>\n" +
            //        "<tr>\n" +
            //        "<td>Watch</td>\n" +
            //        "<td align=" + Convert.ToChar(34) + "center" + Convert.ToChar(34) + ">35.00</td>\n" +
            //        "</tr>\n" +
            //        "<tr>\n" +
            //        "<td>Laptop</td>\n" +
            //        "<td align=" + Convert.ToChar(34) + "center" + Convert.ToChar(34) + ">250.00</td>\n" +
            //        "</tr>\n" +
            //        "</table>\n\n" +
            //    "</body>\n" +
            //    "</html>";

            strPath = Server.MapPath("HTMLTableTagExample4.html");
            strHTML = File.ReadAllText(strPath);

            txtHtmlTableTagAttributes.Text = strHTML;

            //to close the DB connection from the constructor
            objHtmlPreview.DisposeDBConnection();

            Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent", "<script language='javascript'>RefreshParent();</script>");
        }
    }

    protected void btnHtmlTableTag_Click(object sender, EventArgs e)
    {
        txtHtmlTableColspan.Text = File.ReadAllText(Server.MapPath("HTMLTableTagExample2.html"));
        txtHtmlTableRowspan.Text = File.ReadAllText(Server.MapPath("HTMLTableTagExample3.html"));
        txtHtmlTableTagAttributes.Text = File.ReadAllText(Server.MapPath("HTMLTableTagExample4.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlTableTag.Text, "HTMLPreview01", "HTMLTableTag1");

        objHtmlPreview.DisposeDBConnection();
        
        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent1", "<script language='javascript'>RefreshParent1('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLTableTag1')</script>");

    }

    protected void btnHtmlTableColspan_Click(object sender, EventArgs e)
    {
        txtHtmlTableTag.Text = File.ReadAllText(Server.MapPath("HTMLTableTagExample1.html"));
        txtHtmlTableRowspan.Text = File.ReadAllText(Server.MapPath("HTMLTableTagExample3.html"));
        txtHtmlTableTagAttributes.Text = File.ReadAllText(Server.MapPath("HTMLTableTagExample4.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlTableColspan.Text, "HTMLPreview01", "HTMLTableTag1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent2", "<script language='javascript'>RefreshParent2('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLTableTag1')</script>");

    }

    protected void btnHtmlTableRowspan_Click(object sender, EventArgs e)
    {
        txtHtmlTableTag.Text = File.ReadAllText(Server.MapPath("HTMLTableTagExample1.html"));
        txtHtmlTableColspan.Text = File.ReadAllText(Server.MapPath("HTMLTableTagExample2.html"));
        txtHtmlTableTagAttributes.Text = File.ReadAllText(Server.MapPath("HTMLTableTagExample4.html"));

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlTableRowspan.Text, "HTMLPreview01", "HTMLTableTag1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent3", "<script language='javascript'>RefreshParent3('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLTableTag1')</script>");

    }

    protected void btnHtmlTableTagAttributes_Click(object sender, EventArgs e)
    {
        txtHtmlTableTag.Text = File.ReadAllText(Server.MapPath("HTMLTableTagExample1.html"));
        txtHtmlTableColspan.Text = File.ReadAllText(Server.MapPath("HTMLTableTagExample2.html"));
        txtHtmlTableRowspan.Text = File.ReadAllText(Server.MapPath("HTMLTableTagExample3.html"));
        
        objHtmlPreview.UpdateHTMLtoDB(txtHtmlTableTagAttributes.Text, "HTMLPreview01", "HTMLTableTag1");

        objHtmlPreview.DisposeDBConnection();

        Page.ClientScript.RegisterStartupScript(this.GetType(), "RefreshParent4", "<script language='javascript'>RefreshParent4('RetrieveHTML.aspx?TBL=HTMLPreview01&Field=HTMLTableTag1')</script>");

    }
}