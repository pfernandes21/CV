# LaTeX CV - Live Editing Setup

A professional CV template in LaTeX with live preview capabilities.

## 📁 Files

- `cv.tex` - Your CV source file (edit this file)
- `cv.pdf` - Compiled PDF output
- `watch_cv.sh` - Live preview script

## 🚀 Quick Start

### 1. Edit Your CV

Open `cv.tex` in your favorite editor and replace the placeholder information with your own details:

- **Personal Information**: Name, contact details, social profiles
- **Summary**: Professional summary
- **Experience**: Work history with achievements
- **Education**: Academic background
- **Skills**: Technical skills and tools
- **Projects**: Notable projects
- **Certifications**: Professional certifications
- **Languages**: Language proficiency
- **Interests**: Personal interests

### 2. Enable Live Preview

To automatically recompile your CV every time you save changes:

```bash
./watch_cv.sh
```

This will:
- Watch for changes to `cv.tex`
- Automatically recompile the PDF when you save
- Show compilation status in the terminal
- Display errors if compilation fails

**Note**: Keep this terminal open while editing. Press `Ctrl+C` to stop.

### 3. View Your CV

Open `cv.pdf` in your PDF viewer. Most modern PDF viewers will automatically refresh when the file updates.

**Recommended PDF viewers with auto-refresh:**
- **macOS**: Preview (built-in), Skim
- **Windows**: SumatraPDF, Acrobat Reader DC
- **Linux**: Evince, Okular

## 📝 Manual Compilation

If you prefer to compile manually instead of using live preview:

```bash
pdflatex cv.tex
```

Run it twice for proper cross-references:

```bash
pdflatex cv.tex && pdflatex cv.tex
```

## 💼 Adding Tech Stacks to Experience

Each job entry now includes a **Tech Stack** section that displays the technologies you used. This helps recruiters quickly see what tools you're proficient with.

### How to Add/Edit Tech Stacks

For each `\cventry`, add a `\techstack{}` command after the closing brace:

```latex
\cventry{2021--Present}{Senior Software Engineer}{Company Name}{Location}{}{
\begin{itemize}
\item Achievement 1
\item Achievement 2
\item Achievement 3
\end{itemize}
\techstack{Python, React, AWS, Docker, Kubernetes, PostgreSQL}
}
```

The tech stack will appear in **blue italic text** below each position.

### Best Practices

1. **Order by relevance**: List the most important technologies first
2. **Be specific**: Instead of "AWS", use "AWS (EC2, S3, Lambda)"
3. **Keep it concise**: 6-10 technologies per role is ideal
4. **Update Technical Skills**: Make sure your Technical Skills section reflects all technologies used across your experiences

### Automatic Skill Aggregation

The **Technical Skills** section should summarize ALL technologies from your experience sections. When you update tech stacks:

1. Add the tech stack to your experience entry using `\techstack{}`
2. Update the Technical Skills section to include those technologies
3. Group similar technologies together (Languages, Frontend, Backend, etc.)

This ensures consistency and makes your CV more ATS-friendly!

## 🎨 Customization

### Change Theme Style

Replace `banking` with another style in line 4 of `cv.tex`:

```latex
\moderncvstyle{banking}  % Options: casual, classic, banking, oldstyle, fancy
```

### Change Color Scheme

Replace `blue` with another color in line 5 of `cv.tex`:

```latex
\moderncvcolor{blue}  % Options: blue, orange, green, red, purple, grey, black
```

### Add a Photo

Uncomment line 19 in `cv.tex` and add your photo:

```latex
\photo[64pt][0.4pt]{photo.jpg}  % 64pt = size, 0.4pt = frame thickness
```

Place `photo.jpg` in the same directory as `cv.tex`.

### Adjust Margins

Modify the scale parameter in line 11 of `cv.tex`:

```latex
\usepackage[scale=0.85]{geometry}  % Smaller scale = larger margins
```

## 🛠️ Troubleshooting

### Compilation Errors

If you see compilation errors:

1. Check the terminal output or `cv.log` file for error details
2. Common issues:
   - Missing closing braces `}`
   - Special characters (use `\&`, `\%`, `\$`, etc.)
   - Incorrect command syntax

### PDF Not Updating

1. Make sure the watch script is running
2. Try closing and reopening the PDF viewer
3. Check that you're saving the `.tex` file

### LaTeX Not Found

If `pdflatex` command is not found:

```bash
eval "$(/usr/libexec/path_helper)"
```

## 📚 LaTeX Tips

### Special Characters

- `&` → `\&`
- `%` → `\%`
- `$` → `\$`
- `_` → `\_`
- `#` → `\#`

### Common Commands

- **Bold**: `\textbf{text}`
- **Italic**: `\textit{text}`
- **Line break**: `\\`
- **New paragraph**: Leave a blank line
- **Bullet lists**: Already included in `\cventry`

## 📖 ModernCV Documentation

The template uses the ModernCV document class. For advanced customization, see:
- [ModernCV on CTAN](https://www.ctan.org/pkg/moderncv)
- [ModernCV Examples](https://github.com/xdanaux/moderncv)

## 📄 Exporting

Your compiled `cv.pdf` is ready to:
- Email to employers
- Upload to job application portals
- Share via cloud storage
- Print for interviews

## ✨ Features

- ✅ Professional, clean design
- ✅ ATS-friendly format
- ✅ Multiple style and color options
- ✅ Social media links (LinkedIn, GitHub)
- ✅ Icon support (phone, email, website)
- ✅ Automatic formatting and spacing
- ✅ Live preview mode

---

**Happy CV editing!** 🎉
