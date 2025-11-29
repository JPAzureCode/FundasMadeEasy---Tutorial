using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data;
using System.Data.SqlClient;


public partial class SQLInteractiveFundas_SQLDATEPARTFunction : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLDATEPARTFunction.aspx", "SQL");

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

        DataSet DS = objSQLInteractive.GetDataSet("SELECT * FROM Order1;");
        divOrdersTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        DataSet DS1 = objSQLInteractive.GetDataSet("SELECT DATEPART(yyyy,OrderDate) AS OrderYear,DATEPART(mm,OrderDate) AS OrderMonth,DATEPART(dd,OrderDate) AS OrderDay FROM Order1 WHERE OrderID = 1001;");
        divDATEPARTFunction.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS1);
        DS.Dispose();

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
    }
}