using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class SQLInteractiveFundas_SQLTop : System.Web.UI.Page
{
    SqlConnection Conn;
   
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLTop.aspx", "SQL");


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


        DataSet FDS = objSQLInteractive.GetDataSet("Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City from Employees");
        divCommon.InnerHtml = objSQLInteractive.GenerateResultInHTML(FDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        FDS.Dispose();
       
        //-----------------------------------------------------------
        // Show top employees 
    
        DataSet CDS = objSQLInteractive.GetDataSet("Select Top 7 a.EmployeeID,a.EmployeeName,a.DateOfBirth,b.Designation, c.DeptName, salary from Employees a, Designation b, Department c where a.DeptID=c.DeptID and a.DesignationId=b.DesignationID order by Salary desc");
        divEMPTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        CDS.Dispose();
        objSQLInteractive.DisposeObjects();
        objSQLInteractive = null;

        //-----------------------------------------------------------
    }
}