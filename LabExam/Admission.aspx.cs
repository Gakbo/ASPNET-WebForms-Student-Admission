using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LabExam
{
    public partial class Addmission : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // The exam hid the upload box on every request, so ticking the check box could never show it.
            // Now it follows the check box, and the file is only required while the box is shown.
            ShowTranscriptUpload(Show_Load.Checked);
        }

        protected void Show_Load_CheckedChanged(object sender, EventArgs e)
        {
            ShowTranscriptUpload(Show_Load.Checked);
        }

        private void ShowTranscriptUpload(bool show)
        {
            SecondarySchoolTranscript_Load.Visible = show;
            RequiredFieldValidator9.Enabled = show;
        }

        protected void DateOfBirth_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = DateofBirth_Date.SelectedDate != DateTime.MinValue
                        && DateofBirth_Date.SelectedDate < DateTime.Today;
        }

        protected void Submit_Btn_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            int admissionId = int.Parse(AdmissionID_Txt.Text.Trim());
            string connectionString = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();

                    using (SqlCommand check = new SqlCommand("SELECT COUNT(*) FROM Admissions WHERE AdmissionID = @AdmissionID", con))
                    {
                        check.Parameters.AddWithValue("@AdmissionID", admissionId);
                        if ((int)check.ExecuteScalar() > 0)
                        {
                            ShowMessage("Admission ID " + admissionId + " already exists. Please use another ID.", false);
                            return;
                        }
                    }

                    string transcriptFile = SaveTranscript(admissionId);

                    string sql = @"INSERT INTO Admissions
                        (AdmissionID, StudentID, StudentName, DateOfBirth, MobileNumber, Semester, AcademicYear, Nationality, TranscriptFile, Program, Note)
                        VALUES (@AdmissionID, @StudentID, @StudentName, @DateOfBirth, @MobileNumber, @Semester, @AcademicYear, @Nationality, @TranscriptFile, @Program, @Note)";

                    using (SqlCommand cmd = new SqlCommand(sql, con))
                    {
                        cmd.Parameters.AddWithValue("@AdmissionID", admissionId);
                        cmd.Parameters.AddWithValue("@StudentID", StudentID_Txt.Text.Trim());
                        cmd.Parameters.AddWithValue("@StudentName", StudentName_Txt.Text.Trim());
                        cmd.Parameters.AddWithValue("@DateOfBirth", DateofBirth_Date.SelectedDate);
                        cmd.Parameters.AddWithValue("@MobileNumber", MobileNumber_Txt.Text.Trim());
                        cmd.Parameters.AddWithValue("@Semester", Semester_List.SelectedValue);
                        cmd.Parameters.AddWithValue("@AcademicYear", AcademicYear_List.SelectedValue);
                        cmd.Parameters.AddWithValue("@Nationality", Nationality_List.SelectedValue);
                        cmd.Parameters.AddWithValue("@TranscriptFile", (object)transcriptFile ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@Program", Program_List.SelectedValue);
                        cmd.Parameters.AddWithValue("@Note", Note_Txt.Text.Trim());
                        cmd.ExecuteNonQuery();
                    }
                }

                ShowMessage("Admission " + admissionId + " was saved.", true);
                ClearForm();
            }
            catch (Exception ex)
            {
                ShowMessage("Could not save the admission: " + ex.Message, false);
            }
        }

        // Saves the uploaded transcript in ~/Uploads and returns its file name (null if none was uploaded).
        private string SaveTranscript(int admissionId)
        {
            if (!SecondarySchoolTranscript_Load.Visible || !SecondarySchoolTranscript_Load.HasFile)
            {
                return null;
            }

            string fileName = admissionId + "_" + Path.GetFileName(SecondarySchoolTranscript_Load.FileName);
            SecondarySchoolTranscript_Load.SaveAs(Server.MapPath("~/Uploads/" + fileName));
            return fileName;
        }

        private void ShowMessage(string text, bool success)
        {
            Message_Lbl.Text = HttpUtility.HtmlEncode(text);
            Message_Lbl.ForeColor = success ? System.Drawing.Color.Green : System.Drawing.Color.Red;
        }

        private void ClearForm()
        {
            AdmissionID_Txt.Text = string.Empty;
            StudentID_Txt.Text = string.Empty;
            StudentName_Txt.Text = string.Empty;
            MobileNumber_Txt.Text = string.Empty;
            Note_Txt.Text = string.Empty;
            DateofBirth_Date.SelectedDates.Clear();
            Semester_List.SelectedIndex = 0;
            AcademicYear_List.SelectedIndex = 0;
            Nationality_List.SelectedIndex = 0;
            Program_List.SelectedIndex = 0;
            Show_Load.Checked = false;
            ShowTranscriptUpload(false);
        }
    }
}
