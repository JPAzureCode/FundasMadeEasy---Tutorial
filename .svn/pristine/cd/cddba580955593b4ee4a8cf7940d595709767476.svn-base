using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class ActivateByURL : System.Web.UI.Page
{
    SqlConnection Conn;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["ActCode"] != "")
        {
            try
            {
                string strActivationKey = Request.QueryString["ActCode"].ToString().Trim();

                string ConStr = ConfigurationSettings.AppSettings["ConStrSQL"].ToString();

                Conn = new SqlConnection(ConStr);

                Conn.Open();

                string strSQL = "Select ActivationCode From LearnerDetails where ActivationCode = '" + strActivationKey + "'";

                SqlCommand Cmd = new SqlCommand();

                Cmd.CommandText = strSQL;
                Cmd.Connection = Conn;
                //int numRows = Cmd.ExecuteNonQuery();

                var objActKey = Cmd.ExecuteScalar();

                string strActKey = "";

                if (objActKey != null)
                    strActKey = (string)objActKey;

                if (strActKey == strActivationKey)
                {
                    Cmd.CommandText = "Update LearnerDetails set Activated = 'Y' Where ActivationCode =  '" + strActivationKey + "'";

                    Cmd.ExecuteNonQuery();

                    clsSQLInteractive objSQLInteractive = new clsSQLInteractive();
                    objSQLInteractive.OpenDBConnection("FundMadeEasyData");

                    string strLoginID = objSQLInteractive.GetDataForColumn("EmailID", "LearnerDetails", "ActivationCode", strActivationKey);

                    Session.Add("LearnerID", strLoginID); objSQLInteractive.DisposeObjects(); objSQLInteractive = null;

                    //Update ActivationKey, so no one can use the same Link to login.
                    Cmd.CommandText = "Update LearnerDetails set ActivationCode = '" + strActivationKey + "Done" + "' Where ActivationCode =  '" + strActivationKey + "'";

                    Cmd.ExecuteNonQuery();

                    lblErrorMsg.Text = "Your Account is activated";

                    Response.Redirect("LearnerDashBoard.aspx");

                }
                else
                    Response.Redirect("LoginTutorial.aspx");

                Cmd.Dispose();

                //Closing DB Connection
                Conn.Close();
            }
            catch (Exception ex)
            {
                lblErrorMsg.Text = ex.Message;
            }
        }
        else
            Response.Redirect("LoginTutorial.aspx");
    }
}