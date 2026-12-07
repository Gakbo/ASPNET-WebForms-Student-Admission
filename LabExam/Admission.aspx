<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admission.aspx.cs" Inherits="LabExam.Addmission" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admission</title>
    <style type="text/css">
        .auto-style1 {
            width: 273px;
        }
        .auto-style2 {
            width: 351px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table style="width: 100%;">
                <tr>
                    <td class="auto-style1">AdmissionID</td>
                    <td class="auto-style2">
                        <asp:TextBox ID="AdmissionID_Txt" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" Text="*" ErrorMessage="Admission ID is required." ControlToValidate="AdmissionID_Txt" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="AdmissionIDNumber" runat="server" Text="*" ErrorMessage="Admission ID must be a whole number." ControlToValidate="AdmissionID_Txt" Operator="DataTypeCheck" Type="Integer" ForeColor="Red" Display="Dynamic"></asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">StudentID</td>
                    <td class="auto-style2">
                        <asp:TextBox ID="StudentID_Txt" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" Text="*" ErrorMessage="Student ID is required." ControlToValidate="StudentID_Txt" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">StudentName</td>
                    <td class="auto-style2">
                        <asp:TextBox ID="StudentName_Txt" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" Text="*" ErrorMessage="Student name is required." ControlToValidate="StudentName_Txt" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Date of Birth</td>
                    <td class="auto-style2">
                        <asp:Calendar ID="DateofBirth_Date" runat="server" VisibleDate="2003-01-10">
                            <%-- Highlights the picked date (by default it looked the same as the other days) --%>
                            <SelectedDayStyle BackColor="#333399" ForeColor="White" Font-Bold="True" />
                        </asp:Calendar>
                    </td>
                    <td>
                        <%-- A RequiredFieldValidator can't check a Calendar (the exam pointed it at Note_Txt),
                             so a CustomValidator checks that a date was picked. --%>
                        <asp:CustomValidator ID="RequiredFieldValidator4" runat="server" Text="*" ErrorMessage="Please select the date of birth." OnServerValidate="DateOfBirth_ServerValidate" ForeColor="Red"></asp:CustomValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">MobileNumber</td>
                    <td class="auto-style2">
                        <asp:TextBox ID="MobileNumber_Txt" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" Text="*" ErrorMessage="Mobile number is required." ControlToValidate="MobileNumber_Txt" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" Text="*" ControlToValidate="MobileNumber_Txt" ErrorMessage="Mobile number must be a Saudi number: 05XXXXXXXX or 9665XXXXXXXX." ValidationExpression="(05|9665)\d{8}" ForeColor="Red" Display="Dynamic"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Semester</td>
                    <td class="auto-style2">
                        <asp:DropDownList ID="Semester_List" runat="server">
                            <asp:ListItem>Select Semester</asp:ListItem>
                            <asp:ListItem>First Semester</asp:ListItem>
                            <asp:ListItem>Second Semester</asp:ListItem>
                            <asp:ListItem>Summer Semester</asp:ListItem>
                        </asp:DropDownList>
                        <br />
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" Text="*" ErrorMessage="Please select a semester." ControlToValidate="Semester_List" InitialValue="Select Semester" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Academic Year</td>
                    <td class="auto-style2">
                        <asp:DropDownList ID="AcademicYear_List" runat="server">
                            <asp:ListItem>Select Year</asp:ListItem>
                            <asp:ListItem>2019</asp:ListItem>
                            <asp:ListItem>2021</asp:ListItem>
                            <asp:ListItem>2023</asp:ListItem>
                            <asp:ListItem>2024</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" Text="*" ErrorMessage="Please select an academic year." ControlToValidate="AcademicYear_List" InitialValue="Select Year" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Nationality</td>
                    <td class="auto-style2">
                        <asp:DropDownList ID="Nationality_List" runat="server">
                            <asp:ListItem>Select Nationality</asp:ListItem>
                            <asp:ListItem>KSA</asp:ListItem>
                            <asp:ListItem>UAE</asp:ListItem>
                            <asp:ListItem>USA</asp:ListItem>
                            <asp:ListItem>UK</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" Text="*" ErrorMessage="Please select a nationality." ControlToValidate="Nationality_List" InitialValue="Select Nationality" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Secondary School Transcript</td>
                    <td class="auto-style2">
                        <asp:FileUpload ID="SecondarySchoolTranscript_Load" runat="server" />
                        <br />
                        <asp:CheckBox ID="Show_Load" runat="server" Text="Upload a transcript" AutoPostBack="True" OnCheckedChanged="Show_Load_CheckedChanged" />
                    </td>
                    <td>
                        <%-- Only checked while the upload box is shown (see Show_Load_CheckedChanged) --%>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" Text="*" ErrorMessage="Please choose the transcript file." ControlToValidate="SecondarySchoolTranscript_Load" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Program</td>
                    <td class="auto-style2">
                        <asp:DropDownList ID="Program_List" runat="server">
                            <asp:ListItem>Select Major</asp:ListItem>
                            <asp:ListItem>CIT</asp:ListItem>
                            <asp:ListItem>ST</asp:ListItem>
                            <asp:ListItem>ACCT</asp:ListItem>
                            <asp:ListItem>MKT</asp:ListItem>
                            <asp:ListItem>HRM</asp:ListItem>
                            <asp:ListItem>SCM</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" Text="*" ErrorMessage="Please select a program." ControlToValidate="Program_List" InitialValue="Select Major" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Note</td>
                    <td class="auto-style2">
                        <asp:TextBox ID="Note_Txt" runat="server" TextMode="MultiLine"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" Text="*" ErrorMessage="Note is required." ControlToValidate="Note_Txt" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td class="auto-style2">
                        <asp:Button ID="Submit_Btn" runat="server" Text="Submit" OnClick="Submit_Btn_Click" />
                        &nbsp;
                        <asp:HyperLink ID="AllData_Link" runat="server" NavigateUrl="~/AllAdmissionData.aspx">View all admissions</asp:HyperLink>
                    </td>
                    <td>&nbsp;</td>
                </tr>
            </table>
        </div>
        <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" />
        <asp:Label ID="Message_Lbl" runat="server" EnableViewState="False"></asp:Label>
    </form>
</body>
</html>
