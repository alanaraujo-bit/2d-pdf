<#
.SYNOPSIS
  Render the README art: docs/images/banner.png and docs/images/botao-download.png.

.DESCRIPTION
  Takes the app screenshots in docs/images/ (app-escuro.png, app-claro.png) and the brand files in
  docs/brand/, and draws the banner in the 2D Tecnologia palette. Run again after new screenshots.
#>
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$Img = Join-Path $Root 'docs\images'
$navy = [Drawing.Color]::FromArgb(0x10, 0x2B, 0x66); $blue = [Drawing.Color]::FromArgb(0x00, 0x5A, 0xAB)
$light = [Drawing.Color]::FromArgb(0x2B, 0x8F, 0xE6); $ink = [Drawing.Color]::FromArgb(0x07, 0x0D, 0x1C)

function New-RoundRect([float]$x, [float]$y, [float]$w, [float]$h, [float]$r) {
  $p = New-Object Drawing.Drawing2D.GraphicsPath; $d = 2 * $r
  $p.AddArc($x, $y, $d, $d, 180, 90); $p.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
  $p.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90); $p.AddArc($x, $y + $h - $d, $d, $d, 90, 90); $p.CloseFigure(); $p
}
function Set-Quality($g) { $g.SmoothingMode = 'AntiAlias'; $g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'HighQuality'; $g.TextRenderingHint = 'AntiAlias' }
function Add-Glow($g, [float]$cx, [float]$cy, [float]$r, [Drawing.Color]$c, [int]$alpha) {
  $p = New-Object Drawing.Drawing2D.GraphicsPath; $p.AddEllipse($cx - $r, $cy - $r, 2 * $r, 2 * $r)
  $b = New-Object Drawing.Drawing2D.PathGradientBrush $p
  $b.CenterColor = [Drawing.Color]::FromArgb($alpha, $c); $b.SurroundColors = @([Drawing.Color]::FromArgb(0, $c))
  $g.FillPath($b, $p)
}
# A screenshot as a floating window: soft shadow, rounded corners, thin light border.
function Add-Window($g, [Drawing.Image]$shot, [float]$x, [float]$y, [float]$w) {
  $h = $w * $shot.Height / $shot.Width; $r = 18
  for ($i = 1; $i -le 28; $i++) {
    $sp = New-RoundRect ($x - $i + 6) ($y - $i + 26) ($w + 2 * $i) ($h + 2 * $i) ($r + $i)
    $g.FillPath((New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb(7, 0, 0, 0))), $sp)
  }
  $clip = New-RoundRect $x $y $w $h $r
  $g.SetClip($clip); $g.DrawImage($shot, $x, $y, $w, $h); $g.ResetClip()
  $g.DrawPath((New-Object Drawing.Pen ([Drawing.Color]::FromArgb(70, 255, 255, 255)), 2), $clip)
}

$W = 2560; $H = 1280
$bmp = New-Object Drawing.Bitmap $W, $H; $g = [Drawing.Graphics]::FromImage($bmp); Set-Quality $g
$bg = New-Object Drawing.Drawing2D.LinearGradientBrush ([Drawing.Point]::new(0, 0)), ([Drawing.Point]::new($W, $H)), ([Drawing.Color]::FromArgb(0x0A, 0x12, 0x26)), $ink
$g.FillRectangle($bg, 0, 0, $W, $H)
Add-Glow $g 1750 520 900 $blue 120
Add-Glow $g 380 1150 700 $navy 160
Add-Glow $g 2300 1150 500 $light 50
# dot grid fading toward the left
for ($y = 40; $y -lt $H; $y += 44) { for ($x = 40; $x -lt $W; $x += 44) {
  $a = [int](10 + 22 * ($x / $W)); $g.FillEllipse((New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb($a, 255, 255, 255))), $x, $y, 3, 3) } }

# windows: dark behind (top right, bleeding off the edge), light in front (lower)
$dark = [Drawing.Image]::FromFile((Join-Path $Img 'app-escuro.png'))
$lightShot = [Drawing.Image]::FromFile((Join-Path $Img 'app-claro.png'))
Add-Window $g $dark 1230 170 1560
Add-Window $g $lightShot 1080 690 1300

# left column
$logo = [Drawing.Image]::FromFile((Join-Path $Root 'docs\brand\2d-tecnologia-logo-white.png'))
$lh = 150; $g.DrawImage($logo, 160, 190, [int]($lh * $logo.Width / $logo.Height), $lh)
$white = [Drawing.Brushes]::White
$soft = New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb(0xC9, 0xD8, 0xF0))
$muted = New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb(0x8F, 0xA6, 0xCC))
$accent = New-Object Drawing.SolidBrush $light
$g.DrawString('2D PDF', (New-Object Drawing.Font 'Segoe UI Semibold', 196, ([Drawing.FontStyle]::Regular), ([Drawing.GraphicsUnit]::Pixel)), $white, 140, 400)
$g.DrawString("Leitor e editor de PDF`npara Windows.", (New-Object Drawing.Font 'Segoe UI Light', 66, ([Drawing.FontStyle]::Regular), ([Drawing.GraphicsUnit]::Pixel)), $soft, 160, 650)
# feature chips
$chipFont = New-Object Drawing.Font 'Segoe UI Semibold', 30, ([Drawing.FontStyle]::Regular), ([Drawing.GraphicsUnit]::Pixel)
$x = 162; $y = 860
foreach ($t in 'Edite', 'Assine', 'Proteja', 'Atualiza sozinho') {
  $sz = $g.MeasureString($t, $chipFont); $cw = $sz.Width + 44
  $chip = New-RoundRect $x $y $cw 58 29
  $g.FillPath((New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb(46, 0x2B, 0x8F, 0xE6))), $chip)
  $g.DrawPath((New-Object Drawing.Pen ([Drawing.Color]::FromArgb(110, 0x2B, 0x8F, 0xE6)), 2), $chip)
  $g.DrawString($t, $chipFont, $white, ($x + 22), ($y + 10)); $x += $cw + 16
}
$g.FillRectangle($accent, 164, 1060, 64, 5)
$g.DrawString('2dtecnologia.com', (New-Object Drawing.Font 'Segoe UI', 36, ([Drawing.FontStyle]::Regular), ([Drawing.GraphicsUnit]::Pixel)), $muted, 160, 1090)
$g.Dispose()
$bmp.Save((Join-Path $Img 'banner.png'), [Drawing.Imaging.ImageFormat]::Png)

# download button (2x for sharp rendering at 273 px)
$bw = 560; $bh = 112
$btn = New-Object Drawing.Bitmap $bw, $bh; $g = [Drawing.Graphics]::FromImage($btn); Set-Quality $g; $g.Clear([Drawing.Color]::Transparent)
$path = New-RoundRect 1 1 ($bw - 2) ($bh - 2) 22
$bb = New-Object Drawing.Drawing2D.LinearGradientBrush ([Drawing.Point]::new(0, 0)), ([Drawing.Point]::new($bw, 0)), $blue, $light
$g.FillPath($bb, $path)
# Windows logo
foreach ($o in @(@(0, 0), @(20, 0), @(0, 20), @(20, 20))) { $g.FillRectangle($white, 60 + $o[0], 37 + $o[1], 17, 17) }
$g.DrawString('Baixar para Windows', (New-Object Drawing.Font 'Segoe UI Semibold', 40, ([Drawing.FontStyle]::Regular), ([Drawing.GraphicsUnit]::Pixel)), $white, 118, 25)
$g.Dispose()
$btn.Save((Join-Path $Img 'botao-download.png'), [Drawing.Imaging.ImageFormat]::Png)
'README art written'
