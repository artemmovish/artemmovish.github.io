# Генерация og-image.png (1200x630) и apple-touch-icon.png (180x180) для сайта-резюме.
Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
$outDir = Split-Path -Parent $PSScriptRoot

function New-RoundedRectPath([float]$x, [float]$y, [float]$w, [float]$h, [float]$r) {
    $path = New-Object System.Drawing.Drawing2D.GraphicsPath
    $d = $r * 2
    $path.AddArc($x, $y, $d, $d, 180, 90)
    $path.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
    $path.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90)
    $path.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
    $path.CloseFigure()
    return $path
}

function New-AntialiasGraphics([System.Drawing.Bitmap]$bmp) {
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
    return $g
}

# ---------------- OG image ----------------
$W = 1200; $H = 630
$bmp = New-Object System.Drawing.Bitmap $W, $H
$g = New-AntialiasGraphics $bmp

$rect = New-Object System.Drawing.Rectangle 0, 0, $W, $H
$bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush $rect, ([System.Drawing.Color]::FromArgb(8, 14, 28)), ([System.Drawing.Color]::FromArgb(15, 28, 56)), 32
$g.FillRectangle($bg, $rect)

# Синие свечения
$glowPath = New-Object System.Drawing.Drawing2D.GraphicsPath
$glowPath.AddEllipse(690, -300, 980, 980)
$glowBrush = New-Object System.Drawing.Drawing2D.PathGradientBrush $glowPath
$glowBrush.CenterColor = [System.Drawing.Color]::FromArgb(105, 37, 99, 235)
$glowBrush.SurroundColors = @([System.Drawing.Color]::FromArgb(0, 37, 99, 235))
$g.FillPath($glowBrush, $glowPath)

$glow2Path = New-Object System.Drawing.Drawing2D.GraphicsPath
$glow2Path.AddEllipse(840, 260, 620, 620)
$glow2 = New-Object System.Drawing.Drawing2D.PathGradientBrush $glow2Path
$glow2.CenterColor = [System.Drawing.Color]::FromArgb(70, 14, 165, 233)
$glow2.SurroundColors = @([System.Drawing.Color]::FromArgb(0, 14, 165, 233))
$g.FillPath($glow2, $glow2Path)

# Сетка
$gridPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(13, 255, 255, 255)), 1
for ($x = 0; $x -le $W; $x += 60) { $g.DrawLine($gridPen, $x, 0, $x, $H) }
for ($y = 0; $y -le $H; $y += 60) { $g.DrawLine($gridPen, 0, $y, $W, $y) }

$white = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(244, 248, 255))
$sky = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(56, 189, 248))
$lightBlue = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(191, 219, 254))
$soft = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(203, 213, 235))
$muted = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(148, 163, 196))

# Плашка сверху
$pillX = 84; $pillY = 70; $pillW = 416; $pillH = 44
$pillPath = New-RoundedRectPath $pillX $pillY $pillW $pillH 22
$pillFill = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(34, 96, 165, 250))
$pillPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(110, 96, 165, 250)), 1.5
$g.FillPath($pillFill, $pillPath)
$g.DrawPath($pillPen, $pillPath)
$fontPill = New-Object System.Drawing.Font 'Segoe UI', 14.5, ([System.Drawing.FontStyle]::Bold)
$pillText = 'РЕЗЮМЕ  ·  C# / .NET-РАЗРАБОТЧИК'
$pillSize = $g.MeasureString($pillText, $fontPill)
$g.DrawString($pillText, $fontPill, $lightBlue, ($pillX + ($pillW - $pillSize.Width) / 2), ($pillY + ($pillH - $pillSize.Height) / 2 - 1))

# Имя
$fontName = New-Object System.Drawing.Font 'Segoe UI', 76, ([System.Drawing.FontStyle]::Bold)
$g.DrawString('Бачинский', $fontName, $white, 78, 128)
$g.DrawString('Артём', $fontName, $white, 78, 201)

# Роль
$fontRole = New-Object System.Drawing.Font 'Segoe UI', 38, ([System.Drawing.FontStyle]::Bold)
$g.DrawString('C# / .NET-разработчик', $fontRole, $sky, 82, 336)

# Разделитель
$linePen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(120, 96, 165, 250)), 2
$g.DrawLine($linePen, 86, 428, 190, 428)

# Кратко об опыте
$fontSmall = New-Object System.Drawing.Font 'Segoe UI', 20, ([System.Drawing.FontStyle]::Regular)
$g.DrawString('2+ года опыта  ·  ASP.NET  ·  микросервисы  ·  RabbitMQ  ·  Redis', $fontSmall, $soft, 84, 446)

# Ссылка и локация
$fontLink = New-Object System.Drawing.Font 'Segoe UI', 21, ([System.Drawing.FontStyle]::Bold)
$g.DrawString('artemmovish.github.io', $fontLink, $lightBlue, 84, 560)
$fontLoc = New-Object System.Drawing.Font 'Segoe UI', 17, ([System.Drawing.FontStyle]::Regular)
$locText = 'Витебск, Беларусь  ·  удалённо / гибрид'
$locSize = $g.MeasureString($locText, $fontLoc)
$g.DrawString($locText, $fontLoc, $muted, (1200 - 84 - $locSize.Width), 562)

# Монограмма справа
$tileX = 932; $tileY = 148; $tileS = 190
$shadowPath = New-RoundedRectPath $tileX ($tileY + 12) $tileS $tileS 44
$tileShadow = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(55, 0, 0, 0))
$g.FillPath($tileShadow, $shadowPath)
$tileRect = New-Object System.Drawing.Rectangle $tileX, $tileY, $tileS, $tileS
$tileBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush $tileRect, ([System.Drawing.Color]::FromArgb(37, 99, 235)), ([System.Drawing.Color]::FromArgb(14, 165, 233)), 45
$tilePath = New-RoundedRectPath $tileX $tileY $tileS $tileS 44
$g.FillPath($tileBrush, $tilePath)
$fontMono = New-Object System.Drawing.Font 'Segoe UI', 80, ([System.Drawing.FontStyle]::Bold)
$monoSize = $g.MeasureString('АБ', $fontMono)
$g.DrawString('АБ', $fontMono, $white, ($tileX + ($tileS - $monoSize.Width) / 2 + 2), ($tileY + ($tileS - $monoSize.Height) / 2 + 2))

# Подпись под монограммой
$fontBadge = New-Object System.Drawing.Font 'Segoe UI', 15.5, ([System.Drawing.FontStyle]::Bold)
$badgeText = 'C#  ·  .NET  ·  PHP  ·  Godot'
$badgeSize = $g.MeasureString($badgeText, $fontBadge)
$g.DrawString($badgeText, $fontBadge, $soft, ($tileX + ($tileS - $badgeSize.Width) / 2), 356)

$g.Dispose()
$bmp.Save((Join-Path $outDir 'og-image.png'), [System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()

# ---------------- Apple touch icon ----------------
$S = 180
$icon = New-Object System.Drawing.Bitmap $S, $S
$ig = New-AntialiasGraphics $icon
$irect = New-Object System.Drawing.Rectangle 0, 0, $S, $S
$ibg = New-Object System.Drawing.Drawing2D.LinearGradientBrush $irect, ([System.Drawing.Color]::FromArgb(37, 99, 235)), ([System.Drawing.Color]::FromArgb(14, 165, 233)), 45
$ig.FillRectangle($ibg, $irect)
$fontIcon = New-Object System.Drawing.Font 'Segoe UI', 72, ([System.Drawing.FontStyle]::Bold)
$isize = $ig.MeasureString('АБ', $fontIcon)
$ig.DrawString('АБ', $fontIcon, [System.Drawing.Brushes]::White, (($S - $isize.Width) / 2 + 2), (($S - $isize.Height) / 2 + 1))
$ig.Dispose()
$icon.Save((Join-Path $outDir 'apple-touch-icon.png'), [System.Drawing.Imaging.ImageFormat]::Png)
$icon.Dispose()

Write-Host 'og-image.png и apple-touch-icon.png готовы'
