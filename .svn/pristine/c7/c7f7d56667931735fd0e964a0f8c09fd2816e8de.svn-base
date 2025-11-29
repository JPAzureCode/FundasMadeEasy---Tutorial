using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Web.Mail;

public partial class CheckMail : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        SendMailToLearner("123asdasd3344");
    }

    Boolean SendMailToLearner(string strActivationCode)
    {

        const string SERVER = "relay-hosting.secureserver.net";
        MailMessage oMail = new System.Web.Mail.MailMessage();
        oMail.From = "DoNotReply@FundasMadeEasy.com";
        oMail.To = "Jayaprakash.Jayaraman@yahoo.com";
        oMail.Subject = "Test email subject";
        oMail.BodyFormat = MailFormat.Html; // enumeration
        oMail.Priority = MailPriority.High; // enumeration
        oMail.Body = "Sent at: " + DateTime.Now + "\n\n This is a test " + strActivationCode ;
        SmtpMail.SmtpServer = SERVER;        
        SmtpMail.Send(oMail);
        oMail = null; // free up resources

        return true;

    }
}