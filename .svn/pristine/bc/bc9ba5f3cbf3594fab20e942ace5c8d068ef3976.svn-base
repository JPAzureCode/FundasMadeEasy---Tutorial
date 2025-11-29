using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_SQLPatIndex : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLPatIndex.aspx", "SQL");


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


        DataSet CDS = objSQLInteractive.GetDataSet("Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City from Employees");
        divEmpTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);


        DataSet FDS = objSQLInteractive.GetDataSet("Select EmployeeID,employeename, PATINDEX ( '%Douglas%' , EmployeeName ) as MatchingName from Employees");
        divSubTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(FDS);

        CDS.Dispose();
        FDS.Dispose();
        objSQLInteractive.DisposeObjects();
        objSQLInteractive = null;
    }
}