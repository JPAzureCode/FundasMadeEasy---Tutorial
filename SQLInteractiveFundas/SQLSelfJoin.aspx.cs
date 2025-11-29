using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class SQLInteractiveFundas_SQLSelfJoin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLSelfJoin.aspx", "SQL");


        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject();
        objSQLFundasCommon = null;
        //-----------------------------------------------------------
        // Show all employees 
        clsSQLInteractive objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundMadeEasyData");


        DataSet CDS = objSQLInteractive.GetDataSet("Select EmployeeID, EmployeeName,ManagerID,Designation from EmployeeInfo");
        divEmpTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        CDS.Dispose();

        //-----------------------------------------------------------
        // Show manager of each employee
             DataSet HDS = objSQLInteractive.GetDataSet(" SELECT a.EmployeeID, a.EmployeeName,a.ManagerID, b.EmployeeName as ManagerName,a.Designation FROM EmployeeInfo a, EmployeeInfo b WHERE a.ManagerID = b.EmployeeID");
        divLSelfTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(HDS);

        HDS.Dispose();
        objSQLInteractive.DisposeObjects();
        objSQLInteractive = null;

        //this.MaintainScrollPositionOnPostBack = true;
    }
}