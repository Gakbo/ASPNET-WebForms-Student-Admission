# ASP.NET Web Forms Student Admission

![.NET Framework](https://img.shields.io/badge/.NET%20Framework-4.7.2-512BD4?logo=dotnet&logoColor=white)
![ASP.NET Web Forms](https://img.shields.io/badge/ASP.NET-Web%20Forms-512BD4)
![C#](https://img.shields.io/badge/C%23-239120?logo=csharp&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL%20Server-LocalDB-CC2927?logo=microsoftsqlserver&logoColor=white)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

An **ASP.NET Web Forms** admission form for a college. A student's details are entered, checked by ASP.NET **validators**, and saved to **SQL Server**. A secondary school transcript can be uploaded. A second page lists every saved admission in a `GridView`.

> 🎓 Lab exam for **CIT-216: Web Authoring and Design 2**. The exam gave the page code in a Word document; the task was to turn it into a working application, fix what was broken, and keep the original idea.

---

## 📸 Screenshots

| Validation | Filled form with transcript |
|:---:|:---:|
| <img src="docs/screenshots/01-validation.png" width="400"> | <img src="docs/screenshots/02-filled-form.png" width="400"> |
| **Saved** | **All admissions** |
| <img src="docs/screenshots/03-saved.png" width="400"> | <img src="docs/screenshots/04-all-admissions.png" width="400"> |

---

## ✨ Features

- **Admission form** (`Admission.aspx`): Admission ID, Student ID, name, date of birth (calendar), mobile number, semester, academic year, nationality, program and a note
- **Validation**
  - Every field is required (`RequiredFieldValidator`); dropdowns must be changed from their "Select …" item (`InitialValue`)
  - Admission ID must be a whole number (`CompareValidator`)
  - Mobile number must be a Saudi number, `05XXXXXXXX` or `9665XXXXXXXX` (`RegularExpressionValidator`)
  - A date of birth before today must be picked (`CustomValidator`)
  - A `ValidationSummary` lists all the problems
- **Transcript upload**: ticking **Upload a transcript** shows a `FileUpload`. The file is then required and saved to `Uploads/` as `<AdmissionID>_<file name>`
- **Saving**: a parameterized `INSERT`, with a friendly message if the Admission ID already exists
- **All admissions** (`AllAdmissionData.aspx`): a `GridView` bound to a `SqlDataSource`
- **No database setup**: the database file ships in `App_Data` and opens through SQL Server LocalDB

---

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| ASP.NET Web Forms (.NET Framework 4.7.2) | Pages, server controls, validators and postbacks |
| C# | Code-behind |
| ADO.NET (`System.Data.SqlClient`) | Duplicate check and insert |
| `SqlDataSource` + `GridView` | Listing the admissions |
| SQL Server LocalDB | Database (`App_Data\AdmissionDB.mdf`) |
| IIS Express | Local web server |

---

## 📂 Project Structure

```
.
├── LabExam.sln
├── docs/screenshots/                # README images
└── LabExam/
    ├── Admission.aspx(.cs)          # Admission form, validation, upload and save
    ├── AllAdmissionData.aspx(.cs)   # GridView of all admissions
    ├── *.designer.cs                # Control declarations for the code-behind
    ├── App_Data/
    │   ├── AdmissionDB.mdf          # Database (Admissions table + 3 demo rows)
    │   └── AdmissionDB_log.ldf
    ├── AdmissionDB.sql              # Script to rebuild the database by hand
    ├── Uploads/                     # Uploaded transcripts
    └── Web.config                   # Connection string "cs" and settings
```

---

## ⚙️ How It Works

### Database

```sql
CREATE TABLE Admissions (
    AdmissionID    INT            NOT NULL PRIMARY KEY,
    StudentID      NVARCHAR(20)   NOT NULL,
    StudentName    NVARCHAR(100)  NOT NULL,
    DateOfBirth    DATE           NOT NULL,
    MobileNumber   NVARCHAR(15)   NOT NULL,
    Semester       NVARCHAR(30)   NOT NULL,
    AcademicYear   NVARCHAR(10)   NOT NULL,
    Nationality    NVARCHAR(30)   NOT NULL,
    TranscriptFile NVARCHAR(260)  NULL,
    Program        NVARCHAR(10)   NOT NULL,
    Note           NVARCHAR(500)  NOT NULL
);
```

### Showing the upload box

The check box posts back, and the upload box and its validator follow it:

```csharp
private void ShowTranscriptUpload(bool show)
{
    SecondarySchoolTranscript_Load.Visible = show;
    RequiredFieldValidator9.Enabled = show;
}
```

### Checking the calendar

A `RequiredFieldValidator` can't validate a `Calendar`, so a `CustomValidator` checks it on the server:

```csharp
protected void DateOfBirth_ServerValidate(object source, ServerValidateEventArgs args)
{
    args.IsValid = DateofBirth_Date.SelectedDate != DateTime.MinValue
                && DateofBirth_Date.SelectedDate < DateTime.Today;
}
```

---

## 🚀 Getting Started

### Requirements

- Windows with **Visual Studio 2026** and the **ASP.NET and web development** workload
  (this includes IIS Express, .NET Framework 4.7.2 and SQL Server LocalDB)

### Run

1. Clone the repository:
   ```bash
   git clone https://github.com/Gakbo/ASPNET-WebForms-Student-Admission.git
   ```
2. Open `LabExam.sln` in Visual Studio.
3. Press **F5**. Visual Studio restores the NuGet packages, builds the site and opens the admission form.

> **Older Visual Studio:** `AdmissionDB.mdf` was made with SQL Server 2025 LocalDB, which comes with Visual Studio 2026. Older LocalDB versions can't open it. In that case delete the two files in `App_Data`, create a new `AdmissionDB.mdf` there (**Add → New Item → SQL Server Database**) and run `AdmissionDB.sql` on it.

---

## 🔧 What Was Fixed

The Word document only had the page markup, part of the code-behind and an empty connection string. To make it run:

- Added a Visual Studio project and solution, a LocalDB database with an `Admissions` table, and the connection string `cs`
- **There was no way to submit**: added a Submit button and the code that saves an admission (parameterized, with a duplicate ID check)
- **The upload box could never be shown**: `Page_Load` hid it on every request, and the check box didn't post back
- The **date of birth** validator was pointed at the Note box. It is now a `CustomValidator` on the calendar, and the picked day is highlighted
- The **mobile number** pattern only accepted the literal text `9665`
- The **dropdowns** passed validation while still on "Select …"
- **Admission ID** accepted text, which would break the `INT` column
- Validators showed their default names (such as "RegularExpressionValidator") instead of real messages
- **AllAdmissionData** had an empty connection string. It now lists every admission

The original control names (including the `Addmission` class name) were kept.

---

## ✅ Testing

**10 test cases** were run in the browser with IIS Express and LocalDB. All of them passed:

| # | Test | Expected | Result |
|---|---|---|:---:|
| 1 | Submit the empty form | All required-field messages in the summary | ✅ |
| 2 | Admission ID `abc`, mobile `12345` | Both rejected | ✅ |
| 3 | No date of birth picked | "Please select the date of birth.", other values kept | ✅ |
| 4 | Tick **Upload a transcript** | The file box appears | ✅ |
| 5 | Ticked, but no file chosen | "Please choose the transcript file." | ✅ |
| 6 | Valid form with a file | "Admission 1 was saved." and `Uploads/1_transcript.txt` created | ✅ |
| 7 | Same Admission ID again | "Admission ID 1 already exists…" | ✅ |
| 8 | Valid form without a transcript, name `Sara O'Neil` | Saved correctly | ✅ |
| 9 | Open **View all admissions** | Every saved row in the grid | ✅ |
| 10 | Build with MSBuild, Debug | 0 errors and 0 warnings | ✅ |

---

## 🔮 Possible Improvements

- Limit uploads to PDF or image files and check their size on the server
- Replace the calendar with a date text box, so far-away birth years are quicker to reach
- Generate the Admission ID automatically
- Add edit and delete to the admissions grid

---

## 📚 Course Information

| | |
|---|---|
| **Course** | CIT-216: Web Authoring and Design 2 |
| **Author** | [Gakbo](https://github.com/Gakbo) |

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).
