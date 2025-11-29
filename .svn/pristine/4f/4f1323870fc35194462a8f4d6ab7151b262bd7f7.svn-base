using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
//using System.Configuration;

//using System.Data;
//using System.Data.SqlClient;

public partial class RetrieveHTML : System.Web.UI.Page
{
    //SqlConnection Conn;
    clsHTMLPreview objHtmlPreview;
    protected void Page_Load(object sender, EventArgs e)
    {

        objHtmlPreview = new clsHTMLPreview();
        //objHtmlPreview.OpenDBConnection();

        //string strDefaultTBL = Request.QueryString["Default"].ToString();
        string strHTMLTBL = Request.QueryString["TBL"].ToString();
        string strColumnName = Request.QueryString["Field"].ToString();

        string strHTMLData = objHtmlPreview.RetrieveHTMLfromDB(strHTMLTBL, strColumnName);

        //if (strHTMLData.ToString().Trim() == "")
        //{
        //    strHTMLData = objHtmlPreview.RetrieveDefaultHTMLfromDB(strDefaultTBL, strColumnName);
        //}

        Response.Write(strHTMLData);

        objHtmlPreview.DisposeDBConnection();
    }
}