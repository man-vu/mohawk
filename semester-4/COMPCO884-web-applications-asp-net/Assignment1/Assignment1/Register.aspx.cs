using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment1
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        /// <summary>
        /// This method handles the Submit button in the registration form. 
        /// It will validate the age of applicant and execute SQL commands to insert new records 
        /// In case of any error, it will show any error in the Literal element
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        protected void SubmitButton_Click(object sender, EventArgs e)
        {
            outputLiteral.Text = "";
            DateTime.TryParse(birthDateTextBox.Text, out DateTime birthDate);

            if (birthDate.Date > DateTime.Today.Date || birthDate.Year < 1900 || birthDate.Year == 1)
            {
                outputLiteral.Text += "<p><span style=\"font-weight: 900;padding: 5px;background-color: red;color:white;\">Invalid birth date.</span></p>";
                return;
            }

            int age = DateTime.Today.Year - birthDate.Year;

            if (age < 18)
            {
                outputLiteral.Text += "<p><span style=\"font-weight: 900;padding: 5px;background-color: red;color:white;\">You must be at least 18 years of age to join the club.</span></p>";
                return;
            }

            try
            {
                //Data Source = localhost; Initial Catalog = HASC; Integrated Security = True
                var connectionString = WebConfigurationManager.ConnectionStrings["HASCConnectionString"].ConnectionString;

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    var command = new SqlCommand($@"SELECT TOP(1) person_id from persons ORDER BY person_id DESC", connection);
                    connection.Open();

                    SqlDataReader reader = command.ExecuteReader();

                    int mostRecentPersonID = 0;

                    if (reader.HasRows)
                    {
                        while (reader.Read())
                        {
                            mostRecentPersonID = reader.GetInt32(0);
                            break;
                        }
                    }

                    reader.Close();

                    command.CommandText = $@"INSERT INTO persons (person_id, first_name, last_name, division_id, email, birth_date)
                                                    VALUES(@person_id, @firstName, @lastName, @divisionID , @email, @birthDate)";
                    command.Parameters.Add("@person_id", System.Data.SqlDbType.Int).Value = mostRecentPersonID + 1;
                    command.Parameters.Add("@firstName", System.Data.SqlDbType.VarChar).Value = firstNameTextBox.Text;
                    command.Parameters.Add("@lastName", System.Data.SqlDbType.VarChar).Value = lastNameTextBox.Text;
                    command.Parameters.Add("@divisionID", System.Data.SqlDbType.Int).Value = int.Parse(divisionDropDownList.SelectedValue);
                    command.Parameters.Add("@email", System.Data.SqlDbType.VarChar).Value = emailTextBox.Text;
                    command.Parameters.Add("@birthDate", System.Data.SqlDbType.Date).Value = birthDate.ToString("yyyy-MM-dd");

                    command.ExecuteNonQuery();
                }

                outputLiteral.Text += "<p><span style=\"font-weight: 900;padding: 5px;background-color: green;color:white;\">Thank you for your interest. The club will be in touch shortly.</span></p>";

                firstNameTextBox.Text = "";
                lastNameTextBox.Text = "";
                divisionDropDownList.SelectedIndex = -1;
                birthDateTextBox.Text = "";
                emailTextBox.Text = "";
            }
            catch (Exception ex)
            {
                outputLiteral.Text += $"<p style=\"color:red;\">{ex.Message}";
            }
            
        }

        /// <summary>
        /// This method will handle the Cancel button and it will clear all the input fields when this button is clicked
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        protected void CancelButton_Click(object sender, EventArgs e)
        {
            firstNameTextBox.Text = "";
            lastNameTextBox.Text = "";
            birthDateTextBox.Text = "";
            emailTextBox.Text = "";
        }
    }
}