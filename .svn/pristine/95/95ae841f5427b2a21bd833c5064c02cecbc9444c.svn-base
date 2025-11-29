using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_SQLRANDFunction : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //---------------------------------------------

        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLRANDFunction.aspx", "SQL");

        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null;

        //-----------------------------------------------------------
        clsSQLInteractive objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundMadeEasyData");

        DataSet DS = objSQLInteractive.GetDataSet("SELECT RAND(), RAND( ), RAND( );");
        divProductsTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        DS = objSQLInteractive.GetDataSet("SELECT RAND(1), RAND( ), RAND( );");
        divRand1.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        DS = objSQLInteractive.GetDataSet("SELECT * FROM Products;");
        divProductsTbl1.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        DS = objSQLInteractive.GetDataSet("SELECT * FROM Products ORDER BY RAND();");
        divRANDFunction.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);
        DS.Dispose();

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
    }
}