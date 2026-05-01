$basePath = "C:\Users\Gaurav Sharma\.gemini\antigravity\brain\bff22d8d-bf6b-4a35-bab7-4d8072c8a8df"
$outputHtml = "C:\laragon\www\TECRAT\mera_website\admin_dashboard_presentation.html"

$slidesData = @(
    @{ file="main_dashboard_1777633115268.png"; isTitle=$true; title="TECRAT Admin Dashboard Overview"; desc="A deep dive into the features and capabilities of the TECRAT School Management System. This presentation outlines the key administrative functions with detailed visual indicators." },
    @{ file="login_page_1777633088140.png"; title="Secure Admin Login"; desc="The entry point for administrators. Ensures secure access to the system. Features industry-standard authentication mechanisms."; features=@("Email & Password fields", "Secure authentication protocols"); arrows=@( @{t="50"; l="50"; label="Login Credentials Form"} ) },
    @{ file="main_dashboard_1777633115268.png"; title="Dashboard Home"; desc="High-level overview of school metrics and daily activities. Provides a snapshot of the institution's operational status."; features=@("Key metric counters (Students, Teachers, etc.)", "Quick action shortcuts", "System notifications summary"); arrows=@( @{t="25"; l="30"; label="Key Metrics Overview"}, @{t="10"; l="90"; label="User Profile & Settings"} ) },
    @{ file="sidebar_menu_expanded_1777633133012.png"; title="Main Navigation Menu"; desc="Comprehensive sidebar menu for accessing all modules. Designed for intuitive navigation across complex administrative tasks."; features=@("Expandable module categories", "Quick access links", "Active state highlighting for current section"); arrows=@( @{t="40"; l="12"; label="Expandable Navigation Modules"} ) },
    @{ file="all_students_1777633152405.png"; title="Student Directory"; desc="List view of all enrolled students with powerful search and filter capabilities to easily locate specific records."; features=@("Global search bar", "Class and section filters", "Quick action buttons (Edit/View/Delete)"); arrows=@( @{t="20"; l="75"; label="Search & Filter Controls"}, @{t="45"; l="92"; label="Record Action Menu"} ) },
    @{ file="add_student_1777633164231.png"; title="Student Enrollment"; desc="Comprehensive form to register new students, capturing their personal, academic, and guardian details accurately."; features=@("Categorized data entry fields", "Required field validation", "Document upload integration"); arrows=@( @{t="40"; l="50"; label="Structured Data Entry Form"} ) },
    @{ file="student_attendance_1777633175000.png"; title="Attendance Management"; desc="Module to mark and track daily student attendance efficiently, ensuring accurate records for compliance and reporting."; features=@("Class and Section selection dropdowns", "Date picker for specific day tracking", "Quick Present/Absent toggles"); arrows=@( @{t="25"; l="40"; label="Class & Date Selection"}, @{t="60"; l="70"; label="Quick Status Toggles"} ) },
    @{ file="student_results_1777633187377.png"; title="Academic Results Processing"; desc="Manage and publish exam results for students. Facilitates the grading process and report card generation."; features=@("Subject-wise marks entry grid", "Automated grade calculation", "Bulk update capabilities"); arrows=@( @{t="40"; l="60"; label="Marks Entry Interface"} ) },
    @{ file="student_fees_1777633197929.png"; title="Fee Collection & Tracking"; desc="Track and collect student fees, view pending dues, and manage financial transactions efficiently."; features=@("Invoice generation module", "Detailed payment history", "Clear due amount indicators"); arrows=@( @{t="45"; l="85"; label="Payment Actions & History"} ) },
    @{ file="all_teachers_list_1777633256810.png"; title="Staff Directory"; desc="Complete directory of all teaching and non-teaching staff, facilitating easy communication and management."; features=@("Detailed staff profiles", "Department and role filters", "Direct contact information access"); arrows=@( @{t="40"; l="50"; label="Staff Grid/List View"} ) },
    @{ file="add_teacher_1777633268984.png"; title="Staff Onboarding"; desc="Streamlined process to onboard new staff members, assigning roles, and recording qualifications."; features=@("Role assignment dropdowns", "Qualification and experience details", "Payroll configuration options"); arrows=@( @{t="30"; l="30"; label="Role & Department Selection"} ) },
    @{ file="library_management_1777633355294.png"; title="Library Operations"; desc="Manage books, track issues and returns, and calculate fines within the school library system."; features=@("Comprehensive book catalog", "Real-time issue/return tracking", "Automated fine calculation"); arrows=@( @{t="40"; l="25"; label="Book Catalog & Status"} ) },
    @{ file="all_exams_list_1777633382781.png"; title="Examination Setup"; desc="Configure exams, terms, and grading scales to align with the institution's academic calendar."; features=@("Exam creation wizard", "Syllabus and subject mapping", "Academic term management"); arrows=@( @{t="25"; l="85"; label="Create New Exam Action"} ) },
    @{ file="schedule_exam_1777633394982.png"; title="Exam Scheduling"; desc="Create detailed timetables for upcoming examinations, avoiding conflicts and ensuring smooth execution."; features=@("Subject mapping to dates", "Time slot configuration", "Room allocation interface"); arrows=@( @{t="50"; l="50"; label="Scheduling Grid Configuration"} ) },
    @{ file="main_dashboard_1777633115268.png"; isConclusion=$true; title="Conclusion"; desc="The TECRAT Admin Dashboard provides a centralized, efficient, and user-friendly interface for comprehensive school management. It streamlines administrative tasks, improves communication, and enhances overall operational efficiency, empowering administrators to focus on strategic growth." }
)

$htmlContent = @"
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard Features Presentation</title>
    <style>
        body { margin: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #0f172a; color: #f8fafc; overflow: hidden; }
        .slides-container { position: relative; width: 100vw; height: 100vh; display: flex; align-items: center; justify-content: center; }
        .slide { position: absolute; top: 0; left: 0; width: 100%; height: 100%; display: none; flex-direction: column; padding: 2rem; padding-bottom: 6rem; box-sizing: border-box; }
        .slide.active { display: flex; animation: fadeIn 0.5s ease-in-out; }
        
        @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        
        .title-card, .conclusion-card { display: flex; flex-direction: column; align-items: center; justify-content: center; height: 100%; text-align: center; }
        .title-card h1, .conclusion-card h1 { font-size: 4rem; margin-bottom: 1.5rem; color: #38bdf8; text-shadow: 0 0 20px rgba(56, 189, 248, 0.3); }
        .title-card p, .conclusion-card p { font-size: 1.5rem; color: #94a3b8; max-width: 800px; line-height: 1.6; }
        
        .content-card { display: flex; height: 100%; gap: 2rem; max-width: 1600px; margin: 0 auto; width: 100%; }
        .image-container { flex: 2; position: relative; background: #1e293b; border-radius: 12px; overflow: hidden; border: 1px solid #334155; display: flex; align-items: center; justify-content: center; box-shadow: 0 10px 30px rgba(0,0,0,0.5);}
        .image-container img { max-width: 100%; max-height: 100%; object-fit: contain; }
        
        .details-container { flex: 1; background: #1e293b; border-radius: 12px; padding: 2.5rem; border: 1px solid #334155; overflow-y: auto; box-shadow: 0 10px 30px rgba(0,0,0,0.5); display: flex; flex-direction: column;}
        .details-container h2 { color: #38bdf8; margin-top: 0; font-size: 2.2rem; border-bottom: 2px solid #334155; padding-bottom: 1rem; margin-bottom: 1.5rem; }
        .details-container p { color: #cbd5e1; font-size: 1.2rem; line-height: 1.7; margin-bottom: 2rem; }
        .details-container h3 { color: #e2e8f0; margin-top: auto; font-size: 1.4rem; margin-bottom: 1rem; }
        .details-container ul { padding-left: 1.5rem; color: #cbd5e1; font-size: 1.15rem; line-height: 1.8; margin: 0; }
        .details-container li { margin-bottom: 0.5rem; }
        
        .arrow { position: absolute; background: rgba(14, 165, 233, 0.95); color: #fff; padding: 0.6rem 1.2rem; border-radius: 8px; font-weight: bold; font-size: 1rem; transform: translate(-50%, -50%); box-shadow: 0 10px 25px rgba(0, 0, 0, 0.5); display: flex; align-items: center; gap: 0.5rem; z-index: 10; animation: pulse 2s infinite; pointer-events: none; border: 1px solid rgba(255,255,255,0.2); }
        .arrow::after { content: ''; position: absolute; top: 100%; left: 50%; margin-left: -10px; border-width: 10px; border-style: solid; border-color: rgba(14, 165, 233, 0.95) transparent transparent transparent; }
        
        @keyframes pulse { 0% { box-shadow: 0 0 0 0 rgba(14, 165, 233, 0.7); } 70% { box-shadow: 0 0 0 15px rgba(14, 165, 233, 0); } 100% { box-shadow: 0 0 0 0 rgba(14, 165, 233, 0); } }
        
        .controls { position: fixed; bottom: 2rem; left: 50%; transform: translateX(-50%); display: flex; gap: 1.5rem; z-index: 100; background: rgba(15, 23, 42, 0.85); padding: 1rem 2.5rem; border-radius: 99px; backdrop-filter: blur(12px); border: 1px solid #334155; box-shadow: 0 10px 25px rgba(0,0,0,0.5); align-items: center;}
        button { background: #38bdf8; color: #0f172a; border: none; padding: 0.8rem 2rem; border-radius: 99px; font-weight: 700; cursor: pointer; transition: all 0.2s; font-size: 1.1rem;}
        button:hover:not(:disabled) { background: #0ea5e9; transform: translateY(-2px); box-shadow: 0 5px 15px rgba(14, 165, 233, 0.4); }
        button:disabled { background: #334155; color: #64748b; cursor: not-allowed; }
        .slide-counter { display: flex; align-items: center; color: #f8fafc; font-weight: bold; font-size: 1.2rem; min-width: 80px; justify-content: center; font-variant-numeric: tabular-nums; }
        .slide-counter span { color: #38bdf8; margin-right: 4px; }
    </style>
</head>
<body>
    <div class="slides-container" id="slides">
"@

$slideIndex = 1
$totalSlides = $slidesData.Count

foreach ($slide in $slidesData) {
    $htmlContent += "        <div class='slide' id='slide-$slideIndex'>`n"
    
    if ($slide.isTitle) {
        $htmlContent += @"
            <div class="title-card">
                <h1>$($slide.title)</h1>
                <p>$($slide.desc)</p>
            </div>
"@
    } elseif ($slide.isConclusion) {
        $htmlContent += @"
            <div class="conclusion-card">
                <h1>$($slide.title)</h1>
                <p>$($slide.desc)</p>
            </div>
"@
    } else {
        $imgBase64 = ""
        $imgPath = Join-Path $basePath $slide.file
        if (Test-Path $imgPath) {
            $bytes = [System.IO.File]::ReadAllBytes($imgPath)
            $imgBase64 = [Convert]::ToBase64String($bytes)
        }
        
        $featuresList = ""
        if ($slide.features) {
            $featuresList = "<h3>&#x1F3AF; Key Features Highlighted</h3><ul>"
            foreach ($f in $slide.features) {
                $featuresList += "<li>$f</li>"
            }
            $featuresList += "</ul>"
        }
        
        $arrowsHtml = ""
        if ($slide.arrows) {
            foreach ($a in $slide.arrows) {
                $arrowsHtml += "<div class='arrow' style='top: $($a.t)%; left: $($a.l)%;'>&#x25B6; $($a.label)</div>"
            }
        }

        $htmlContent += @"
            <div class="content-card">
                <div class="image-container">
                    <img src="data:image/png;base64,$imgBase64" alt="$($slide.title)">
                    $arrowsHtml
                </div>
                <div class="details-container">
                    <h2>$($slide.title)</h2>
                    <p>$($slide.desc)</p>
                    $featuresList
                </div>
            </div>
"@
    }
    
    $htmlContent += "        </div>`n"
    $slideIndex++
}

$htmlContent += @"
    </div>
    <div class="controls">
        <button id="prevBtn" onclick="prevSlide()" disabled>← Previous</button>
        <div class="slide-counter"><span id="currentSlide">1</span> / $totalSlides</div>
        <button id="nextBtn" onclick="nextSlide()">Next →</button>
    </div>

    <script>
        let currentSlide = 1;
        const totalSlides = $totalSlides;
        
        function showSlide(n) {
            document.querySelectorAll('.slide').forEach(s => s.classList.remove('active'));
            document.getElementById('slide-' + n).classList.add('active');
            
            document.getElementById('currentSlide').innerText = n;
            document.getElementById('prevBtn').disabled = n === 1;
            document.getElementById('nextBtn').disabled = n === totalSlides;
        }
        
        function nextSlide() {
            if (currentSlide < totalSlides) {
                currentSlide++;
                showSlide(currentSlide);
            }
        }
        
        function prevSlide() {
            if (currentSlide > 1) {
                currentSlide--;
                showSlide(currentSlide);
            }
        }
        
        document.addEventListener('keydown', (e) => {
            if (e.key === 'ArrowRight' || e.key === ' ') {
                e.preventDefault();
                nextSlide();
            }
            if (e.key === 'ArrowLeft') {
                e.preventDefault();
                prevSlide();
            }
        });
        
        // Initialize
        showSlide(1);
    </script>
</body>
</html>
"@

[System.IO.File]::WriteAllText($outputHtml, $htmlContent, [System.Text.Encoding]::UTF8)
Write-Host "Presentation generated at $outputHtml"
