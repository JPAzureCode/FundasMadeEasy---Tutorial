using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class SQLInteractiveFundas_SQLWhere : System.Web.UI.Page
{
    SqlConnection Conn;
    clsSQLInteractive objSQLInteractive;
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLWhere.aspx", "SQL");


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


        DataSet CDS = objSQLInteractive.GetDataSet("Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,PhoneNo,City from Employees");
        divEMPTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        CDS.Dispose();
      
        //-----------------------------------------------------------
        // use of where clause in select statement


        DataSet EDS = objSQLInteractive.GetDataSet("Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,PhoneNo,City from Employees where city='Salt Lake City'");
        divSelectEMPTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(EDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        EDS.Dispose();
        objSQLInteractive.DisposeObjects();
        objSQLInteractive = null;
    }
}