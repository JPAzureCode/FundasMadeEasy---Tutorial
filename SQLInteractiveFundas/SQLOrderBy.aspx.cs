using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class SQLInteractiveFundas_SQLOrderBy : System.Web.UI.Page
{
    
    
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLOrderBy.aspx", "SQL");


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
        clsSQLInteractive objSQLInteractive;
        objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundMadeEasyData");


        DataSet CDS = objSQLInteractive.GetDataSet("Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City from Employees");
        divSameEMPTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        CDS.Dispose();
     
        //-----------------------------------------------------------
     

        DataSet EDS = objSQLInteractive.GetDataSet("Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City from Employees order by Employeename");
        divSelectEMPTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(EDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        EDS.Dispose();
     
        //-----------------------------------------------------------
        // use of order by clause in select statement desc
       
        DataSet FDS = objSQLInteractive.GetDataSet("Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City from Employees order by Employeename desc");
        divSelectEMPTBLDESC.InnerHtml = objSQLInteractive.GenerateResultInHTML(FDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        FDS.Dispose();
        objSQLInteractive.DisposeObjects();
        objSQLInteractive = null;
    }
}