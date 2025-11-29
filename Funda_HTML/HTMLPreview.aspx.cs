using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
//using System.Configuration;

//using System.Data;
//using System.Data.SqlClient;

public partial class HTMLPreview : System.Web.UI.Page
{
    clsHTMLPreview objHtmlPreview;
    protected void Page_Load(object sender, EventArgs e)
    {
        objHtmlPreview = new clsHTMLPreview();

        //objHtmlPreview.OpenDBConnection();

        if (!Page.IsPostBack)
        {
            txtHtmlCode.Text = "<html>\n" +
            "<head>\n" +
                "<title>This is Title</title>\n" +
            "</head>\n" +
            "<body>\n" +
                "<i>This is a test</i> <br>\n" +
                "<i>This is a test</i> <br>\n" +
            "</body>\n" +
            "</html>";            

            string strDefaultText = "<html><body><H4> Click the Execute HTML Button to Preview the HTML.</H4></body></html>";
            //objHtmlPreview.UpdateDefaultHTML("HTMLDefaultValues", "HTMLPreview_one", strDefaultText);
            objHtmlPreview.UpdateHTMLtoDB(strDefaultText, "HTMLDefaultValues", "HTMLPreview_one");

            objHtmlPreview.DisposeDBConnection();
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        objHtmlPreview.UpdateHTMLtoDB(txtHtmlCode.Text, "HTMLPreview", "HTMLPreview_one");

        objHtmlPreview.DisposeDBConnection();

        //Page.RegisterStartupScript("RefreshParent", "<script language='javascript'>RefreshParent()</script>");
    }
}