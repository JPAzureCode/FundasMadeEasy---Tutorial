using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_SQLSQRTFunction : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //---------------------------------------------

        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLSQRTFunction.aspx", "SQL");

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

        DataSet DS = objSQLInteractive.GetDataSet("SELECT * FROM Products;");
        divProductsTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        DS = objSQLInteractive.GetDataSet("SELECT SQRT(16) as SquareRoot;");
        divSQRTFunction.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        DS = objSQLInteractive.GetDataSet("SELECT ProductName, SQRT(ProductPrice) as SqrtPrice FROM Products;");
        divSQRTFunctionTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS); 
        DS.Dispose();

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;


    }
}