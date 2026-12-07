<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AllAdmissionData.aspx.cs" Inherits="LabExam.AllAdmissionData" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>All Admission Data</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>All Admission Data</h2>
            <asp:GridView ID="GridView1" runat="server" DataSourceID="SqlDataSource1" CellPadding="4"
                EmptyDataText="No admissions yet.">
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:cs %>"
                SelectCommand="SELECT AdmissionID, StudentID, StudentName, CONVERT(char(10), DateOfBirth, 23) AS DateOfBirth, MobileNumber, Semester, AcademicYear, Nationality, TranscriptFile, Program, Note FROM Admissions ORDER BY AdmissionID">
            </asp:SqlDataSource>
            <br />
            <asp:HyperLink ID="Back_Link" runat="server" NavigateUrl="~/Admission.aspx">Add another admission</asp:HyperLink>
        </div>
    </form>
</body>
</html>
