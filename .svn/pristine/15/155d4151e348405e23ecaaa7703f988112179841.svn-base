using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class SQLInteractiveFundas_SQLDistinct : System.Web.UI.Page
{
    SqlConnection Conn;
    clsSQLInteractive objSQLInteractive;
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLDistinct.aspx", "SQL");
        

        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject(); 
        objSQLFundasCommon = null;
        //-----------------------------------------------------------

        // Show all customers 
        objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundMadeEasyData");


        DataSet CDS = objSQLInteractive.GetDataSet("Select * from Customers");
        divCustTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        CDS.Dispose();
             
        DataSet DS =objSQLInteractive.GetDataSet("Select Distinct City from Customers");
        divOrdersTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        DS.Dispose();
        objSQLInteractive.DisposeObjects(); 
        objSQLInteractive = null;
    }
    
}