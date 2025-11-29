using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class SQLInteractiveFundas_SQLLeftJoin : System.Web.UI.Page
{
 
   protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLLeftJoin.aspx", "SQL");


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


        DataSet CDS = objSQLInteractive.GetDataSet("Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City,Salary from Employees");
        divEMPTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);
 
        CDS.Dispose();

        //-----------------------------------------------------------
        // Show all departments 
         DataSet FDS = objSQLInteractive.GetDataSet("Select DeptID,DeptName from Department");
        divDeptTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(FDS);
  

        FDS.Dispose();
        //-----------------------------------------------------------


        DataSet HDS = objSQLInteractive.GetDataSet("Select A.DeptID,A.DeptName, B.EmployeeID,B.EmployeeName,B.DateOfBirth,B.DesignationID,B.City,B.Salary from Department A left Join  Employees B on A.DeptID=B.DeptID");
        divLeftTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(HDS);

        HDS.Dispose();
        objSQLInteractive.DisposeObjects();
        objSQLInteractive = null;

        //this.MaintainScrollPositionOnPostBack = true;
    }
}