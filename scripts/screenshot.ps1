# Screenshot + OCR script using PowerShell and Tesseract
# Dependencies: Tesseract OCR installed at C:\Program Files\Tesseract-OCR

param(
    [string]$SavePath = "$env:TEMP\screenshot.png",
    [switch]$OCR = $true
)

Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Windows.Forms

# Capture full screen
$screen = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$bitmap = New-Object System.Drawing.Bitmap($screen.Width, $screen.Height)
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
$graphics.CopyFromScreen($screen.Location, [System.Drawing.Point]::Empty, $screen.Size)

# Save screenshot
$bitmap.Save($SavePath, [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bitmap.Dispose()

Write-Output "Screenshot saved: $SavePath"

# Run OCR
if ($OCR) {
    $tesseract = "C:\Program Files\Tesseract-OCR\tesseract.exe"
    $lang = "eng+rus"
    
    $result = & $tesseract $SavePath stdout -l $lang 2>$null
    $exitCode = $LASTEXITCODE
    
    if ($exitCode -eq 0 -and $result) {
        Write-Output "=== OCR TEXT ==="
        Write-Output $result
    } else {
        Write-Output "OCR failed or no text found"
    }
}