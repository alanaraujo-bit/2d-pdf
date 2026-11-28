<#
.SYNOPSIS
  Render packaging/windows/installer-banner.bmp, the 2D Tecnologia banner at the top of the setup dialogs.

.DESCRIPTION
  Draws the brand gradient, the white "2D" mark, the product name and the app icon. Run it again after
  changing docs/brand/ or assets/app-icon/; the result is committed so packaging needs no extra tools.
#>
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$Root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$W = 740; $H = 88
$bmp = New-Object Drawing.Bitmap $W, $H, ([Drawing.Imaging.PixelFormat]::Format24bppRgb)
$g = [Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = 'AntiAlias'; $g.InterpolationMode = 'HighQualityBicubic'; $g.TextRenderingHint = 'AntiAliasGridFit'

$navy = [Drawing.Color]::FromArgb(0x10, 0x2B, 0x66)
$blue = [Drawing.Color]::FromArgb(0x00, 0x5A, 0xAB)
$grad = New-Object Drawing.Drawing2D.LinearGradientBrush ([Drawing.Point]::new(0, 0)), ([Drawing.Point]::new($W, 0)), $navy, $blue
$g.FillRectangle($grad, 0, 0, $W, $H)

# The white "2D" mark (the logo above its wordmark).
$white = [Drawing.Image]::FromFile((Join-Path $Root 'docs\brand\2d-tecnologia-logo-white.png'))
$crop = New-Object Drawing.Rectangle 0, 0, $white.Width, 705
$mh = 56; $mw = [int]($mh * $white.Width / 705)
$g.DrawImage($white, (New-Object Drawing.Rectangle 22, 16, $mw, $mh), $crop, 'Pixel')

$title = New-Object Drawing.Font 'Segoe UI Semibold', 26, ([Drawing.FontStyle]::Regular), ([Drawing.GraphicsUnit]::Pixel)
$sub = New-Object Drawing.Font 'Segoe UI', 14, ([Drawing.FontStyle]::Regular), ([Drawing.GraphicsUnit]::Pixel)
$x = 22 + $mw + 18
$g.DrawString('2D PDF', $title, [Drawing.Brushes]::White, $x, 14)
$g.DrawString('Leitor e editor de PDF  ·  2D Tecnologia', $sub, (New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb(0xD6, 0xE4, 0xF7))), ($x + 2), 50)

$icon = [Drawing.Image]::FromFile((Join-Path $Root 'assets\app-icon\hicolor\128x128\apps\com.tecnologia2d.pdf2d.png'))
$g.DrawImage($icon, ($W - 22 - 68), 10, 68, 68)
$g.Dispose()
$out = Join-Path $PSScriptRoot 'installer-banner.bmp'
$bmp.Save($out, [Drawing.Imaging.ImageFormat]::Bmp)
"wrote $out"
