# BUILD_VOL2_PDF.PS1  Assemble complete Hungarian Formula Student Suspension Optimization Methodologies (Volume II)
#   -> HTML5 + marked.js + KaTeX + CSS Paged Media -> Headless Microsoft Edge Print-to-PDF

$ErrorActionPreference = "Stop"
$root = (Get-Location).Path
$v2Dir = Join-Path $root "Suspension_Design_Handbook\Volume_II_Optimization_Methodologies"
$utf8  = New-Object System.Text.UTF8Encoding($false)

# 1. Assemble complete Markdown payload (Front Matter -> V2_Ch01..V2_Ch10 -> Bibliography)
$parts = New-Object System.Collections.Generic.List[string]

$fm = [System.IO.File]::ReadAllText((Join-Path $v2Dir "_research\vol2_front_matter.md"), $utf8)
$parts.Add('<div class="section-break"></div>' + "`r`n`r`n" + $fm)

$chFiles = Get-ChildItem (Join-Path $v2Dir "chapters\V2_Ch*.md") | Sort-Object Name
foreach ($f in $chFiles) {
    $txt = [System.IO.File]::ReadAllText($f.FullName, $utf8)
    # Adjust relative image paths from ../figures/ to figures/ (HTML sits in Volume_II_Optimization_Methodologies/)
    $txt = $txt -replace '\(\.\./figures/', '(figures/'
    # Convert any local file:/// links to clean code badges for print-readiness
    $txt = [regex]::Replace($txt, '\[([^\]]+)\]\(file:///[^\)]+\)', '`$1`')
    $parts.Add('<div class="chapter-break"></div>' + "`r`n`r`n" + $txt)
}

$bm = [System.IO.File]::ReadAllText((Join-Path $v2Dir "_research\vol2_back_matter_bibliography.md"), $utf8)
$parts.Add('<div class="chapter-break"></div>' + "`r`n`r`n" + $bm)

$fullMd = ($parts -join "`r`n`r`n")
$masterMdPath = Join-Path $v2Dir "Formula_Student_Suspension_Optimization_Methodologies_Vol2.md"
[System.IO.File]::WriteAllText($masterMdPath, $fullMd, $utf8)

# Escape JSON string safely for inline JS embedding
$mdJson = $fullMd | ConvertTo-Json -Compress

# 2. Build publication-grade HTML5 document with KaTeX + marked.js + CSS Paged Media
$html = @'
<!DOCTYPE html>
<html lang="hu">
<head>
<meta charset="UTF-8">
<title>Formula Student Futómű-optimalizálási Módszertanok — II. kötet</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.16.11/dist/katex.min.css">
<script src="https://cdn.jsdelivr.net/npm/marked@12.0.2/marked.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/katex@0.16.11/dist/katex.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/katex@0.16.11/dist/contrib/auto-render.min.js"></script>
<style>
  @page {
    size: A4 portrait;
    margin: 18mm 15mm 19mm 15mm;
    @top-left {
      content: "Formula Student • Futómű-optimalizálási Módszertanok (II. kötet)";
      font-family: 'Segoe UI', Arial, sans-serif;
      font-size: 7.5pt;
      color: #64748B;
      border-bottom: 0.5pt solid #CBD5E1;
      padding-bottom: 3pt;
      margin-bottom: 6pt;
    }
    @bottom-left {
      content: "Önálló Optimalizálási Módszertanok • Első elvű Clean-Room kiadás (2026.12)";
      font-family: 'Segoe UI', Arial, sans-serif;
      font-size: 7.5pt;
      color: #64748B;
    }
    @bottom-right {
      content: counter(page) " / " counter(pages);
      font-family: 'Segoe UI', Arial, sans-serif;
      font-size: 8pt;
      font-weight: 600;
      color: #1B365D;
    }
  }
  @page :first {
    margin: 0;
    @top-left { content: none; }
    @bottom-left { content: none; }
    @bottom-right { content: none; }
  }

  * { box-sizing: border-box; }
  body {
    font-family: 'Segoe UI', -apple-system, BlinkMacSystemFont, Arial, sans-serif;
    font-size: 9.6pt;
    line-height: 1.52;
    color: #1E293B;
    margin: 0;
    padding: 0;
    background: #FFFFFF;
  }

  /* Cover Page */
  .cover {
    width: 100%;
    height: 297mm;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    background: linear-gradient(160deg, #0D1F3C 0%, #1B365D 55%, #0F2A3F 100%);
    color: #FFFFFF;
    padding: 26mm 22mm 20mm 22mm;
    page-break-after: always;
    break-after: page;
    position: relative;
    overflow: hidden;
  }
  .cover-accent {
    position: absolute; top: 0; left: 0; right: 0; height: 6mm;
    background: linear-gradient(90deg, #007A53 0%, #D97706 50%, #C8102E 100%);
  }
  .cover-tag {
    display: inline-block;
    background: rgba(255,255,255,0.12);
    border: 1px solid rgba(255,255,255,0.28);
    padding: 4pt 11pt;
    border-radius: 4pt;
    font-size: 8.5pt;
    letter-spacing: 1.4pt;
    text-transform: uppercase;
    font-weight: 600;
    color: #E2E8F0;
    margin-bottom: 14mm;
  }
  .cover h1 {
    font-size: 27pt;
    line-height: 1.18;
    font-weight: 800;
    margin: 0 0 8mm 0;
    color: #FFFFFF;
    border: none;
    padding: 0;
  }
  .cover-sub {
    font-size: 12.6pt;
    line-height: 1.45;
    color: #CBD5E1;
    margin: 0 0 14mm 0;
    font-weight: 400;
  }
  .cover-pills {
    display: flex; gap: 8pt; flex-wrap: wrap; margin-bottom: 16mm;
  }
  .pill {
    background: rgba(0,122,83,0.28);
    border: 1px solid rgba(52,211,153,0.65);
    color: #D1FAE5;
    padding: 4pt 10pt;
    border-radius: 999px;
    font-size: 8.5pt;
    font-weight: 600;
  }
  .pill-blue {
    background: rgba(37,99,235,0.24);
    border-color: rgba(96,165,250,0.65);
    color: #DBEAFE;
  }
  .pill-red {
    background: rgba(200,16,46,0.24);
    border-color: rgba(248,113,113,0.65);
    color: #FFE4E6;
  }
  .cover-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 10pt;
    background: rgba(255,255,255,0.07);
    border: 1px solid rgba(255,255,255,0.16);
    border-radius: 6pt;
    padding: 12pt 14pt;
    font-size: 8.8pt;
  }
  .cover-grid div strong { display: block; font-size: 7.5pt; text-transform: uppercase; letter-spacing: 0.7pt; color: #94A3B8; margin-bottom: 2pt; }
  .cover-footer {
    border-top: 1px solid rgba(255,255,255,0.20);
    padding-top: 8pt;
    font-size: 8.2pt;
    color: #94A3B8;
    display: flex;
    justify-content: space-between;
  }

  /* TOC Page */
  #toc-container {
    page-break-after: always;
    break-after: page;
  }
  .toc-title {
    font-size: 18pt;
    font-weight: 800;
    color: #1B365D;
    border-bottom: 2pt solid #007A53;
    padding-bottom: 5pt;
    margin: 0 0 10pt 0;
  }
  .toc-list { list-style: none; padding: 0; margin: 0; }
  .toc-list li { margin: 2.3pt 0; }
  .toc-list a { text-decoration: none; color: #1E293B; display: block; }
  .toc-l1 { font-weight: 700; font-size: 9.7pt; color: #1B365D !important; margin-top: 6pt !important; border-bottom: 0.4pt dotted #CBD5E1; padding-bottom: 1.5pt; }
  .toc-l2 { padding-left: 12pt; font-size: 8.8pt; color: #334155 !important; }
  .toc-l3 { padding-left: 24pt; font-size: 8.0pt; color: #64748B !important; }

  /* Headings & Pagination Hygiene */
  .chapter-break { page-break-before: always; break-before: page; }
  .section-break { page-break-before: always; break-before: page; }
  h1 {
    font-size: 17pt;
    font-weight: 800;
    color: #1B365D;
    border-bottom: 2pt solid #007A53;
    padding-bottom: 4pt;
    margin: 4pt 0 10pt 0;
    page-break-after: avoid; break-after: avoid;
  }
  h2 {
    font-size: 12.4pt;
    font-weight: 700;
    color: #1B365D;
    margin: 14pt 0 6pt 0;
    border-left: 3.5pt solid #1B365D;
    padding-left: 7pt;
    page-break-after: avoid; break-after: avoid;
  }
  h3 {
    font-size: 10.5pt;
    font-weight: 700;
    color: #0F172A;
    margin: 11pt 0 4pt 0;
    page-break-after: avoid; break-after: avoid;
  }
  h4 {
    font-size: 9.4pt;
    font-weight: 700;
    color: #334155;
    margin: 9pt 0 4pt 0;
    page-break-after: avoid; break-after: avoid;
  }
  p { margin: 0 0 6.5pt 0; text-align: justify; hyphens: auto; }
  ul, ol { margin: 3pt 0 7pt 0; padding-left: 16pt; }
  li { margin: 2pt 0; }
  hr { border: none; border-top: 0.6pt solid #E2E8F0; margin: 10pt 0; }
  code {
    font-family: Consolas, 'Courier New', monospace;
    font-size: 8.4pt;
    background: #F1F5F9;
    color: #0F172A;
    padding: 0.5pt 3pt;
    border-radius: 2.5pt;
  }

  /* Callout Boxes */
  blockquote {
    margin: 9pt 0;
    padding: 8pt 11pt;
    background: #F8FAFC;
    border-left: 3.5pt solid #007A53;
    border-top: 0.5pt solid #E2E8F0;
    border-right: 0.5pt solid #E2E8F0;
    border-bottom: 0.5pt solid #E2E8F0;
    border-radius: 0 4pt 4pt 0;
    break-inside: avoid;
    page-break-inside: avoid;
    font-size: 9pt;
  }
  blockquote p:last-child { margin-bottom: 0; }

  /* Tables */
  table {
    width: 100%;
    border-collapse: collapse;
    margin: 6pt 0 10pt 0;
    font-size: 8.0pt;
    line-height: 1.35;
    table-layout: auto;
  }
  thead { display: table-header-group; }
  tr { break-inside: avoid; page-break-inside: avoid; }
  th {
    background: #1B365D;
    color: #FFFFFF;
    font-weight: 700;
    text-align: left;
    padding: 4.5pt 5pt;
    border: 0.5pt solid #1B365D;
  }
  td {
    padding: 4pt 5pt;
    border: 0.5pt solid #CBD5E1;
    vertical-align: top;
  }
  tbody tr:nth-child(even) { background: #F8FAFC; }

  /* Figures & Captions */
  .figure-block {
    break-inside: avoid;
    page-break-inside: avoid;
    margin: 10pt 0 11pt 0;
    text-align: center;
    padding: 6pt;
    border: 0.5pt solid #E2E8F0;
    border-radius: 4pt;
    background: #FFFFFF;
  }
  .figure-block img {
    max-width: 100%;
    max-height: 112mm;
    height: auto;
    display: block;
    margin: 0 auto 5pt auto;
  }
  .figure-caption {
    font-size: 8.3pt;
    color: #334155;
    text-align: justify;
    margin: 0;
    line-height: 1.38;
  }

  /* KaTeX display math */
  .katex-display {
    margin: 7pt 0 !important;
    overflow-x: auto;
    overflow-y: hidden;
    font-size: 0.96em;
  }
  .katex { font-size: 1.0em; }
</style>
</head>
<body>

<div class="cover">
  <div class="cover-accent"></div>
  <div>
    <div class="cover-tag">Formula Student • Graduális Optimalizálási Kézikönyv • II. Kötet</div>
    <h1>Formula Student<br>Futómű-optimalizálási Módszertanok</h1>
    <div class="cover-sub">
      Önálló, első elvű optimalizálási keretrendszer és többkritériumú rendszerszintézis:<br>
      Merevség–rugalmasság egyensúly, DAA vs. 5-lengőkaros topológia, nyomtáv-paradoxon, compliance-büdzsé, aero-platform rugózás, Roll Center, ARB/Heave és modális lengéscsillapítás
    </div>
    <div class="cover-pills">
      <span class="pill">Első Elvű Járműdinamika</span>
      <span class="pill pill-blue">Pareto &amp; Robusztus MDO</span>
      <span class="pill pill-red">DAA vs. 5-Link ML &amp; Decoupled</span>
    </div>
  </div>
  <div>
    <div class="cover-grid">
      <div><strong>Kötet &amp; Dátum</strong>II. kötet (v1.0) — 2026. december</div>
      <div><strong>Koordinátarendszer</strong>ISO 8855 (+X előre, +Y balra, +Z felfelé)</div>
      <div><strong>Terjedelem</strong>10 fejezet • 18 ábra • 23 táblázat • 52 kiemelt egyenlet</div>
      <div><strong>Szakirodalmi alap</strong>28 hitelesített forrás (Milliken, Guiggiani, Dixon, Pacejka, Mitchell, Rajamani, Katz, Reimpell, Wong, Smith, Staniforth)</div>
      <div><strong>Módszertani függetlenség</strong>100% Clean-Room első elvű matematikai formuláció és verifikáció</div>
      <div><strong>Kapcsolódás</strong>Szerves folytatása az I. kötet (1–9. fejezet) elméleti alapjainak</div>
    </div>
    <div class="cover-footer" style="margin-top: 12mm;">
      <span>Formula Student Futómű-optimalizálási Kézikönyv — II. kötet</span>
      <span>Első elvű Clean-Room kiadás</span>
    </div>
  </div>
</div>

<div id="toc-container">
  <div class="toc-title">Tartalomjegyzék</div>
  <ul id="toc-list" class="toc-list"></ul>
</div>

<div id="content"></div>

<script>
  const mdSource = __MD_JSON_PLACEHOLDER__;

  // Protect LaTeX math from marked.js markdown parsing
  const mathStore = [];
  function protectMath(text) {
    text = text.replace(/\$\$([\s\S]+?)\$\$/g, (m) => {
      mathStore.push(m);
      return '@@MATH_' + (mathStore.length - 1) + '@@';
    });
    text = text.replace(/(?<!\\)\$([^\$\r\n]+?)(?<!\\)\$/g, (m) => {
      mathStore.push(m);
      return '@@MATH_' + (mathStore.length - 1) + '@@';
    });
    return text;
  }
  function restoreMath(html) {
    return html.replace(/@@MATH_(\d+)@@/g, (_, idx) => mathStore[Number(idx)]);
  }

  marked.setOptions({ gfm: true, breaks: false });
  const rawHtml = marked.parse(protectMath(mdSource));
  const contentEl = document.getElementById('content');
  contentEl.innerHTML = restoreMath(rawHtml);

  // Group every figure <p><img ...></p> + following <p><strong>V2-X.Y. ábra:</strong>...</p> into .figure-block
  const ps = Array.from(contentEl.querySelectorAll('p'));
  ps.forEach((p) => {
    const img = p.querySelector('img');
    if (img && p.children.length === 1) {
      const next = p.nextElementSibling;
      const box = document.createElement('div');
      box.className = 'figure-block';
      p.parentNode.insertBefore(box, p);
      box.appendChild(img);
      p.remove();
      if (next && next.tagName === 'P' && /ábra:/i.test(next.textContent)) {
        next.className = 'figure-caption';
        box.appendChild(next);
      }
    }
  });

  // Build clickable 3-level TOC from H1, H2, H3 BEFORE KaTeX renders
  const tocList = document.getElementById('toc-list');
  const headings = contentEl.querySelectorAll('h1, h2, h3');
  headings.forEach((h, i) => {
    if (h.tagName === 'H3' && /Hivatkozott források|Szakirodalmi hivatkozások/i.test(h.textContent)) return;
    const id = 'sec-' + i;
    h.id = id;
    const li = document.createElement('li');
    const a  = document.createElement('a');
    a.href = '#' + id;
    a.innerHTML = h.innerHTML;
    if (h.tagName === 'H1') li.className = 'toc-l1';
    else if (h.tagName === 'H2') li.className = 'toc-l2';
    else li.className = 'toc-l3';
    li.appendChild(a);
    tocList.appendChild(li);
  });

  // Render KaTeX across entire document (including TOC)
  renderMathInElement(document.body, {
    delimiters: [
      { left: '$$', right: '$$', display: true },
      { left: '$',  right: '$',  display: false }
    ],
    throwOnError: false,
    strict: false
  });
</script>
</body>
</html>
'@
$html = $html.Replace('__MD_JSON_PLACEHOLDER__', $mdJson)

$htmlPath = Join-Path $v2Dir "Formula_Student_Suspension_Optimization_Methodologies_Vol2.html"
$pdfPath  = Join-Path $v2Dir "Formula_Student_Suspension_Optimization_Methodologies_Vol2.pdf"
[System.IO.File]::WriteAllText($htmlPath, $html, $utf8)
Write-Host "Generated HTML: $htmlPath"

# 3. Print to PDF via Headless Microsoft Edge
$edge = "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
$fileUrl = "file:///" + ($htmlPath -replace '\\', '/' -replace ' ', '%20')
$tmpProf = Join-Path $env:TEMP "edge_pdf_vol2_prof"
Write-Host "Rendering Volume II PDF with Headless Edge..."
$edgeArgs = @(
    "--headless=new",
    "--disable-gpu",
    "--no-sandbox",
    "--no-pdf-header-footer",
    "--user-data-dir=`"$tmpProf`"",
    "--virtual-time-budget=20000",
    "--print-to-pdf=`"$pdfPath`"",
    "`"$fileUrl`""
)
Start-Process -FilePath $edge -ArgumentList $edgeArgs -Wait -NoNewWindow

Start-Sleep -Seconds 2
if (Test-Path $pdfPath) {
    $sz = [math]::Round((Get-Item $pdfPath).Length / 1MB, 2)
    Write-Host "[SUCCESS] PDF generated: $pdfPath ($sz MB)"
} else {
    Write-Error "Volume II PDF generation failed!"
}
