using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
public partial class SQLInteractiveFundas_SQLANDOR : System.Web.UI.Page
{
    SqlConnection Conn;
    clsSQLInteractive objSQLInteractive;
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLANDOR.aspx", "SQL");


        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject();
        objSQLFundasCommon = null;
        //-----------------------------------------------------------
        objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundMadeEasyData");

        //show all designations
        DataSet SDS = objSQLInteractive.GetDataSet("Select * from Designation");
        divDesignation.InnerHtml = objSQLInteractive.GenerateResultInHTML(SDS);
        SDS.Dispose();

        // Show all customers 
        DataSet CDS = objSQLInteractive.GetDataSet("Select Top 5 EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City from Employees");
        divSameEMPTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        CDS.Dispose();
        //objSQLInteractive.DisposeObjects();
        //objSQLInteractive = null;
        //-----------------------------------------------------------
        // use of where clause in select statement
        //objSQLInteractive = new clsSQLInteractive();
        //objSQLInteractive.OpenDBConnection("FundMadeEasyData");


        DataSet EDS = objSQLInteractive.GetDataSet("Select a.EmployeeName,b.Designation ,a.City from Employees a, Designation b where a.DesignationID=b.DesignationId AND b.Designation='CTO' AND a.City='San Francisco'");
        divSelectEMPTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(EDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        EDS.Dispose();
        //objSQLInteractive.DisposeObjects();
        //objSQLInteractive = null;

        // use of where clause in select statement
        //objSQLInteractive = new clsSQLInteractive();
        //objSQLInteractive.OpenDBConnection("FundMadeEasyData");


        DataSet FDS = objSQLInteractive.GetDataSet("Select EmployeeID,EmployeeName,City from Employees Where City='New York'or City='New Orleans'");
        divORCityTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(FDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        FDS.Dispose();
        objSQLInteractive.DisposeObjects();
        objSQLInteractive = null;
    }
}