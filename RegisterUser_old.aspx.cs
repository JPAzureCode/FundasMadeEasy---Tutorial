using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

//using System.Net.Mail;
//using System.Net;

using System.Web.Mail;

public partial class RegisterUser_old : System.Web.UI.Page
{
    SqlConnection Conn;
    protected void Page_Load(object sender, EventArgs e)
    {
        string ConStr = ConfigurationSettings.AppSettings["ConStrSQL"].ToString();

        Conn = new SqlConnection(ConStr);

        Conn.Open();

        if (!Page.IsPostBack)
        {
            string strSQL = "Select CountryID, Country From Country";
            DataSet DS = GetDataSet(strSQL);

            ddlCountry.DataSource = AddSelectToDropDown(DS, "CountryID", "Country");
            ddlCountry.DataValueField = "CountryID";
            ddlCountry.DataTextField = "Country";
            ddlCountry.DataBind();
        }
    }

    public DataSet GetDataSet(string SQL)
    {
        //SqlConnection conn = new SqlConnection(ConnectionString);
        SqlDataAdapter da = new SqlDataAdapter();
        SqlCommand cmd = Conn.CreateCommand();
        cmd.CommandText = SQL;
        da.SelectCommand = cmd;
        DataSet ds = new DataSet();

        //conn.Open();
        da.Fill(ds);
        //conn.Close();

        return ds;
    }

    public DataTable AddSelectToDropDown(DataSet DSNew, string Column1, string Column2)
    {
        DataTable NewTable = new DataTable("tblAddData");
        //NewTable.Columns.Add("DepartmentID");
        //NewTable.Columns.Add("DeptDescription");
        NewTable.Columns.Add(Column1);
        NewTable.Columns.Add(Column2);

        NewTable.Rows.Add(0, "Select");

        int rowCount = 0;
        foreach (DataRow row in DSNew.Tables[0].Rows)
        {
            NewTable.Rows.Add(DSNew.Tables[0].Rows[rowCount].ItemArray[0].ToString(),
                                            DSNew.Tables[0].Rows[rowCount].ItemArray[1].ToString());
            rowCount++;
        }

        return NewTable;
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        //Boolean boolTemp = CheckMandatory();

        if (CheckMandatory() == true)
        {
            try
            {
                int intAge = 0;
                string strSex = "";

                if (txtAge.Text.ToString().Trim() != "")
                {
                    intAge = Convert.ToInt32(txtAge.Text.ToString().Trim());

                }

                if (ddlSex.SelectedValue != "S")
                    strSex = ddlSex.SelectedValue.ToString();
                else
                    strSex = "";

                string strActivationCode = CreateActivationCode();

                string strSQL = "Insert into LearnerDetails (FirstName, LastName, EmailID, Password, Age, Sex, City, Country, ActivationCode) " +
                                    " Values('" + txtFirstName.Text.ToString().Trim() + "', '" +
                                                txtLastName.Text.ToString().Trim() + "', '" +
                                                txtEmailID.Text.ToString().Trim() + "', '" +
                                                txtPassword.Text.ToString().Trim() + "', " +
                                                intAge + ", '" +
                                                strSex + "', '" +
                                                txtCity.Text.ToString().Trim() + "', " +
                                                ddlCountry.SelectedValue + ", '" + 
                                                strActivationCode + "')";

                SqlCommand Cmd = new SqlCommand();

                Cmd.CommandText = strSQL;
                Cmd.Connection = Conn;
                int numRows = Cmd.ExecuteNonQuery();

                //Response.Write("Registered Successfully, Check Your Email and Activate Your Account.<br />Welcome to the World of SQL.");
                lblErrorMsg.Text = "Registered Successfully, Check Your Email and Activate Your Account.<br />Welcome to the World of SQL.";

                SendMailToLearner(strActivationCode);

                Cmd.Dispose();

                Response.Redirect("RegisteredUserConfirmation.aspx");
            }
            catch(Exception Ex)
            {
                lblErrorMsg.Text = lblErrorMsg.Text  +  Ex.Message;
            }
        }
    }

    Boolean CheckMandatory()
    {
        if (txtFirstName.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "First Name is Mandatory";
            return false;
        }
        else if (txtLastName.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "Last Name is Mandatory";
            return false;
        }
            
        else if (txtEmailID.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "Email ID is Mandatory";
            return false;
        }
        else if (CheckEmail() == true)
        {
            lblErrorMsg.Text = "Email ID is already Used";
            return false;
        }
        else if (txtPassword.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "Password is Mandatory";
            return false;
        }

        else if (txtConfirmPassword.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "Confirm Password is Mandatory";
            return false;
        }
        else if (txtConfirmPassword.Text.ToString().Trim() != txtPassword.Text.ToString().Trim())
        {
            lblErrorMsg.Text = "Password and Confirm Password do not Match";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
            return false;
        }

        else if (txtCity.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "City is Mandatory";
            return false;
        }
        else if (ddlCountry.SelectedValue == "0")
        {
            lblErrorMsg.Text = "Country Information is Mandatory";
            return false;
        }

        return true;
    }

    Boolean CheckEmail()
    {
        SqlCommand Cmd = new SqlCommand();

        Cmd.CommandText = "Select EmailID From LearnerDetails where EmailID = '" + txtEmailID.Text.ToString().Trim() + "'";
        Cmd.Connection = Conn;

        SqlDataReader rd = Cmd.ExecuteReader();

        if (rd.Read())
        {
            rd.Close();
            return true;    //Exists
        }
        else
        {
            rd.Close();
            return false;   //Deos not Exists
        }
    }

    Boolean SendMailToLearner(string strActivationCode)
    {
 
       const string SERVER = "relay-hosting.secureserver.net";
       MailMessage oMail = new System.Web.Mail.MailMessage();
       oMail.From = "DoNotReply@FundasMadeEasy.com";
       oMail.To = "Jayaprakash.Jayaraman@yahoo.com";
       oMail.Subject = "Activate Your SQL Fundas Account";
       oMail.BodyFormat = MailFormat.Html; // enumeration
       oMail.Priority = MailPriority.High; // enumeration

       string strEmailBody = "Hi, Click on the Link Shown Below to activate Your SQL Fundas Account <br /><br />" +
                                "http://www.FundasMadeEasy.com/ActivateByURL.aspx?ActCode=" + strActivationCode + "<br /><br />" +
                                "Your Loginid: " + txtEmailID.Text.ToString().Trim() + "<br />" +
                                "Password: " + txtPassword.Text.ToString().Trim() + "<br /><br />" +
                                "If You are not able to activate use the URL shown below and the Activation Code: " + strActivationCode + "<br /><br />" +
                                "http://www.FundasMadeEasy.com/ActivateAccount.aspx";
       oMail.Body = strEmailBody;
       SmtpMail.SmtpServer = SERVER;
       SmtpMail.Send(oMail);
       oMail = null; // free up resources

       return true;
    }

    //Boolean SendMailToLearnerXXX( string strActivationCode)
    //{
    //    string _strFromEmailID = "DoNotReply@FundasMadeEasy.com";
    //    string _strToEmailID = txtEmailID.Text.ToString().Trim(); //"Jayaprakash.Jayaraman@yahoo.com";
    //    string _strSubject = "Activate Your SQL Fundas Account";
    //    string _strMailBody = "Hi\n\nClick on the Link Shown Below to activate Your SQL Fundas Account\n\nYour Loginid:\nPassword:\n\n" +
    //                            "If You are not able to activate copy the URL shown below and use this Activation Code: " + strActivationCode + "\n\n" ;

    //    //Response.Write(strMailID.ToString() + "<br>");
    //    //MailMessage mailObj = new MailMessage(txtFromEmailID.Text, strMailID.ToString(), txtSubject.Text, txtMailContent.Text);
    //    MailMessage mailObj = new MailMessage(_strFromEmailID, _strToEmailID, _strSubject, _strMailBody);
    //    //SmtpClient SMTPServer = new SmtpClient("localhost", 25);
    //    //SmtpClient SMTPServer = new SmtpClient("localhost");
    //    try
    //    {

    //        System.Net.Mail.SmtpClient client = new System.Net.Mail.SmtpClient("smtp.secureserver.net", 25);
    //        client.Send(mailObj);

    //        //SMTPServer.Send(mailObj);

    //        lblErrorMsg.Text = lblErrorMsg.Text + "\n\neMail Sent, Successfully";

           
    //    }
    //    catch (Exception ex)
    //    {
    //        lblErrorMsg.Text = ex.ToString();
    //        return false;
    //    }  
        
    //    return true;
    //}

    string CreateActivationCode()
    {
        Random rnd = new Random();

        int intRndNum = rnd.Next(099, 999999);

        //string strDate = DateTime.Now.ToString("dd-MMM-yyyy HH:MM:ss");

        string strDate = DateTime.Now.ToString("ddMMMyyyyHHMMss");

        string strActivationCode = intRndNum.ToString() + strDate;

        return strActivationCode;
    }
}