using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_SQLDATEADDFunction : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //---------------------------------------------

        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLDATEADDFunction.aspx", "SQL");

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

        DataSet DS = objSQLInteractive.GetDataSet("Select * from  Order1");
        divOrdersTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        DS = objSQLInteractive.GetDataSet("SELECT OrderID,CompanyName,DATEADD(day,60,OrderDate) AS PayByDate FROM Order1;");
        divDATEADDFunction.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);
        DS.Dispose();

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;

    }
}