using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_ActivateAccount : System.Web.UI.Page
{
    SqlConnection Conn;
    protected void Page_Load(object sender, EventArgs e)
    {
        string ConStr = ConfigurationSettings.AppSettings["ConStrSQL"].ToString();

        Conn = new SqlConnection(ConStr);

        Conn.Open();
    }

    protected void btnActivateKey_Click(object sender, EventArgs e)
    {
        if (txtActivationKey.Text.ToString().Trim() != "")
        {
            try
            {
                string strSQL = "Select ActivationCode From LearnerDetails where ActivationCode = '" + txtActivationKey.Text.ToString().Trim() + "'";

                SqlCommand Cmd = new SqlCommand();

                Cmd.CommandText = strSQL;
                Cmd.Connection = Conn;
                //int numRows = Cmd.ExecuteNonQuery();

                var objActKey = Cmd.ExecuteScalar();

                string strActKey = "";

                if (objActKey != null)
                    strActKey = (string)objActKey;

                txtActivationKey.Text = txtActivationKey.Text.ToString().Trim();

                if (strActKey.ToString().ToLower() == txtActivationKey.Text.ToString().ToLower())
                {
                    Cmd.CommandText = "Update LearnerDetails set Activated = 'Y' Where ActivationCode =  '" + txtActivationKey.Text.ToString().Trim() + "'";

                    Cmd.ExecuteNonQuery();

                    clsSQLInteractive objSQLInteractive = new clsSQLInteractive();
                    objSQLInteractive.OpenDBConnection("FundMadeEasyData");

                    string strLoginID = objSQLInteractive.GetDataForColumn("EmailID", "LearnerDetails", "ActivationCode", txtActivationKey.Text.ToString().Trim());

                    Session.Add("LearnerID", strLoginID); objSQLInteractive.DisposeObjects(); objSQLInteractive = null;

                    //Update ActivationKey, so no one can use the same Link to login.
                    Cmd.CommandText = "Update LearnerDetails set ActivationCode = '" + strActKey + "Done" + "' Where ActivationCode =  '" + strActKey + "'";

                    Cmd.ExecuteNonQuery();

                    lblErrorMsg.Text = "Your Account is activated";

                    Response.Redirect("LearnerDashBoard.aspx");

                }
                else
                    lblErrorMsg.Text = "Not a Valid Activation Key";

                Cmd.Dispose();
            }
            catch (Exception ex)
            {
                lblErrorMsg.Text = ex.Message;
            }
        }   //Closing If

        //Closing DB Connection
        Conn.Close();
    }
}