using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class ForgotPasswordConfirmation : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("ForgotPasswordConfirmation.aspx", "SQL");
        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null; 
        //-----------------------------------------------------------
    }
}