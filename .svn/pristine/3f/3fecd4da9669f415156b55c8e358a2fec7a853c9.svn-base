using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for clsAboutUSPrivacyContact
/// </summary>
public class clsAboutUSPrivacyContact
{
	public clsAboutUSPrivacyContact()
	{
		//
		// TODO: Add constructor logic here
		//
	}

    public string GetAboutUSLeftMenu(string strWebPage)
    {
        string strLeftMenu = "";
        //if (strSQLLevel.ToString().ToLower() == "basic")
        //{

        string[,] arrLeftMenu = new String[,]
            {
                {"About Fundas Tutorial", "AboutUs.aspx"},      
                {"About Copyright", "CopyRight.aspx"},
                {"About Privacy", "PrivacyPolicy.aspx"},
                //{"About Helping", ""},
                {"About ContactUs", "ContactUs.aspx"}    
 
            };

        strLeftMenu = "\t<h2 class=" + Convert.ToChar(34) + "left" + Convert.ToChar(34) + ">" +
                                        "<span class=" + Convert.ToChar(34) + "leftheader" + Convert.ToChar(34) + "> About Fundas Tutorial</span></h2>\n";
        for (int i = 0; i < (arrLeftMenu.Length / 2); i++)
        {
            if (arrLeftMenu[i, 1].ToString().ToLower() == strWebPage.ToString().ToLower()) //Make it Bold
                strLeftMenu += "\t\t\t<a href=" + Convert.ToChar(34) + arrLeftMenu[i, 1] + Convert.ToChar(34) +
                            " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + "><b>" + arrLeftMenu[i, 0] + "</b></a>\n";
            else
                strLeftMenu += "\t\t\t<a href=" + Convert.ToChar(34) + arrLeftMenu[i, 1] + Convert.ToChar(34) +
                            " Target=" + Convert.ToChar(34) + "_top" + Convert.ToChar(34) + ">" + arrLeftMenu[i, 0] + "</a>\n";

        }

        return strLeftMenu;
    }
}