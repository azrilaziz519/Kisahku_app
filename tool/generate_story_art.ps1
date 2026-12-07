param([switch]$Preview, [switch]$Force, [int]$Limit = 0)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

$root = Split-Path -Parent $PSScriptRoot
$promptFile = Join-Path $root 'NOVEL_IMAGE_PROMPTS_20_NOVELS.md'
$promptText = Get-Content $promptFile -Raw -Encoding UTF8
$assetMatches = [regex]::Matches(
  $promptText,
  '(?m)^### Cover[^\r\n]*`(?<cover>assets/novel_covers/[^`]+)`\r?$|^`(?<chapter>assets/story_illustrations/[^`]+)`\r?$'
)

function Get-Theme([string]$title) {
  switch -Regex ($title.ToLowerInvariant()) {
    'stasiun|peron|kereta' { return 'station' }
    'pendekar|sumpah' { return 'martial' }
    'akademi|sagara' { return 'academy' }
    'matahari|reinkarnasi' { return 'ice' }
    'roti|kedai' { return 'bakery' }
    'radio|tahun depan' { return 'science' }
    'rumah nomor|rumah tujuh' { return 'haunted' }
    'lorong ketiga belas' { return 'horror' }
    'kucing|detektif' { return 'cat' }
    'arsiparis|museum' { return 'archive' }
    'kontrak|mahkota pasir' { return 'royal' }
    'laut kaca|penjelajah laut' { return 'sea' }
    'desa di balik kabut' { return 'mist' }
    'penjaga gerbang|penjaga hutan|desa arunika' { return 'forest' }
    default { return 'mystery' }
  }
}

function Get-Palette([string]$theme) {
  switch ($theme) {
    station { return @('#14233E', '#D98B70', '#FFD394', '#183544') }
    martial { return @('#10242D', '#799B78', '#F3D28A', '#152B2B') }
    academy { return @('#102746', '#178D9A', '#9EF3E7', '#123955') }
    ice { return @('#111B3D', '#7EB7D6', '#D5F5FF', '#1A3154') }
    bakery { return @('#332039', '#C77F65', '#FFE0A0', '#47303D') }
    science { return @('#101A3A', '#526FA9', '#B4E9FF', '#15243F') }
    haunted { return @('#151323', '#5C526D', '#E7B76E', '#211B2C') }
    horror { return @('#100E1D', '#604D69', '#D8A7B8', '#171323') }
    cat { return @('#172635', '#648A92', '#F5C77C', '#1D3038') }
    archive { return @('#171735', '#655B9E', '#E8D59D', '#252448') }
    royal { return @('#321A32', '#AA684D', '#F1CF80', '#422535') }
    sea { return @('#09253A', '#2495A4', '#B6F1E7', '#12364A') }
    mist { return @('#17212F', '#73818B', '#D8D8BD', '#26343D') }
    forest { return @('#102A2B', '#537D62', '#D7D28D', '#193A36') }
    default { return @('#171B35', '#66708D', '#E9CC92', '#20263A') }
  }
}

function Get-Color([string]$hex, [int]$alpha = 255) {
  $color = [System.Drawing.ColorTranslator]::FromHtml($hex)
  return [System.Drawing.Color]::FromArgb($alpha, $color.R, $color.G, $color.B)
}

function Fill-Polygon {
  param($graphics, $color, $coordinates)
  $points = [System.Drawing.PointF[]]@(
    for ($i = 0; $i -lt $coordinates.Length; $i += 2) {
      [System.Drawing.PointF]::new($coordinates[$i], $coordinates[$i + 1])
    }
  )
  $brush = [System.Drawing.SolidBrush]::new($color)
  $graphics.FillPolygon($brush, $points)
  $brush.Dispose()
}

function Draw-Tree($graphics, [float]$x, [float]$baseY, [float]$size, [System.Drawing.Color]$color) {
  $brush = [System.Drawing.SolidBrush]::new($color)
  $trunk = [System.Drawing.Pen]::new($color, [Math]::Max(3, $size * 0.1))
  $graphics.DrawLine($trunk, $x, $baseY, $x, $baseY - $size * 0.42)
  $graphics.FillEllipse($brush, $x - $size * 0.42, $baseY - $size, $size * 0.84, $size * 0.78)
  $graphics.FillEllipse($brush, $x - $size * 0.31, $baseY - $size * 1.18, $size * 0.62, $size * 0.62)
  $trunk.Dispose()
  $brush.Dispose()
}

function Draw-Hero($graphics, [float]$x, [float]$baseY, [float]$scale, [System.Drawing.Color]$shade, [System.Drawing.Color]$light) {
  $shadow = [System.Drawing.SolidBrush]::new($shade)
  $rim = [System.Drawing.Pen]::new($light, [Math]::Max(1, $scale * 0.035))
  $head = $scale * 0.2
  $graphics.FillEllipse($shadow, $x - $head / 2, $baseY - $scale, $head, $head)
  Fill-Polygon $graphics $shade ([float[]]@(
    ($x - $scale * 0.18), ($baseY - $scale * 0.79),
    ($x + $scale * 0.14), ($baseY - $scale * 0.79),
    ($x + $scale * 0.24), ($baseY - $scale * 0.27),
    ($x - $scale * 0.25), ($baseY - $scale * 0.27)
  ))
  Fill-Polygon $graphics $shade ([float[]]@(
    ($x - $scale * 0.13), ($baseY - $scale * 0.27),
    ($x - $scale * 0.01), ($baseY - $scale * 0.27),
    ($x - $scale * 0.09), $baseY,
    ($x - $scale * 0.23), $baseY
  ))
  Fill-Polygon $graphics $shade ([float[]]@(
    ($x + $scale * 0.04), ($baseY - $scale * 0.27),
    ($x + $scale * 0.19), ($baseY - $scale * 0.27),
    ($x + $scale * 0.28), $baseY,
    ($x + $scale * 0.12), $baseY
  ))
  $graphics.DrawLine($rim, $x - $scale * 0.15, $baseY - $scale * 0.67, $x - $scale * 0.35, $baseY - $scale * 0.39)
  $graphics.DrawLine($rim, $x + $scale * 0.12, $baseY - $scale * 0.66, $x + $scale * 0.31, $baseY - $scale * 0.45)
  $rim.Dispose()
  $shadow.Dispose()
}

function Draw-Scene($graphics, [int]$width, [int]$height, [string]$theme, [string]$prompt, [System.Random]$random, [bool]$cover) {
  $palette = Get-Palette $theme
  $top = Get-Color $palette[0]
  $middle = Get-Color $palette[1]
  $accent = Get-Color $palette[2]
  $rect = [System.Drawing.Rectangle]::new(0, 0, $width, $height)
  $sky = [System.Drawing.Drawing2D.LinearGradientBrush]::new($rect, $top, $middle, 90)
  $graphics.FillRectangle($sky, $rect)
  $sky.Dispose()

  $glowX = [float]($width * (0.25 + $random.NextDouble() * 0.5))
  $glowY = [float]($height * (0.19 + $random.NextDouble() * 0.19))
  for ($ring = 5; $ring -ge 1; $ring--) {
    $glow = [System.Drawing.SolidBrush]::new(
      [System.Drawing.Color]::FromArgb(12 + (6 - $ring) * 7, $accent.R, $accent.G, $accent.B)
    )
    $diameter = $width * (0.18 + $ring * 0.13)
    $graphics.FillEllipse($glow, $glowX - $diameter / 2, $glowY - $diameter / 2, $diameter, $diameter)
    $glow.Dispose()
  }

  $orb = [System.Drawing.SolidBrush]::new((Get-Color $palette[2] 220))
  $orbSize = $width * (0.09 + $random.NextDouble() * 0.05)
  $graphics.FillEllipse($orb, $glowX - $orbSize / 2, $glowY - $orbSize / 2, $orbSize, $orbSize)
  $orb.Dispose()

  $star = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::FromArgb(130, 238, 241, 233))
  for ($i = 0; $i -lt [Math]::Floor($width * $height / 4200); $i++) {
    $r = 1 + $random.NextDouble() * 2.4
    $graphics.FillEllipse($star, $random.Next(0, $width), $random.Next(0, [int]($height * 0.6)), $r, $r)
  }
  $star.Dispose()

  $far = Get-Color $palette[3] 180
  $near = Get-Color $palette[3]
  Fill-Polygon -graphics $graphics -color $far -coordinates ([float[]]@(
    0, ($height * 0.59), ($width * 0.18), ($height * 0.37),
    ($width * 0.36), ($height * 0.59), ($width * 0.58), ($height * 0.34),
    ($width * 0.83), ($height * 0.61), $width, ($height * 0.43),
    $width, $height, 0, $height
  ))
  Fill-Polygon $graphics $near ([float[]]@(
    0, ($height * 0.73), ($width * 0.25), ($height * 0.57),
    ($width * 0.47), ($height * 0.75), ($width * 0.7), ($height * 0.56),
    $width, ($height * 0.72), $width, $height, 0, $height
  ))

  switch ($theme) {
    { $_ -in 'forest', 'mist', 'mystery' } {
      Draw-Tree $graphics ($width * 0.12) ($height * 0.77) ($height * 0.39) $near
      Draw-Tree $graphics ($width * 0.89) ($height * 0.75) ($height * 0.46) $near
      $archPen = [System.Drawing.Pen]::new($accent, [Math]::Max(3, $width * 0.018))
      $graphics.DrawArc($archPen, $width * 0.25, $height * 0.37, $width * 0.5, $height * 0.49, 180, 180)
      $graphics.DrawLine($archPen, $width * 0.25, $height * 0.61, $width * 0.25, $height * 0.84)
      $graphics.DrawLine($archPen, $width * 0.75, $height * 0.61, $width * 0.75, $height * 0.84)
      $archPen.Dispose()
    }
    station {
      $building = [System.Drawing.SolidBrush]::new($near)
      $graphics.FillRectangle($building, $width * 0.12, $height * 0.43, $width * 0.76, $height * 0.3)
      $roofColor = [System.Drawing.Pen]::new($accent, [Math]::Max(3, $width * 0.025))
      $graphics.DrawLine($roofColor, $width * 0.08, $height * 0.45, $width * 0.5, $height * 0.31)
      $graphics.DrawLine($roofColor, $width * 0.5, $height * 0.31, $width * 0.92, $height * 0.45)
      $graphics.DrawEllipse($roofColor, $width * 0.42, $height * 0.38, $width * 0.16, $width * 0.16)
      $graphics.DrawLine($roofColor, $width * 0.5, $height * 0.4, $width * 0.5, $height * 0.46)
      $roofColor.Dispose()
      $building.Dispose()
      $track = [System.Drawing.Pen]::new($accent, [Math]::Max(2, $width * 0.012))
      $graphics.DrawLine($track, $width * 0.36, $height * 0.69, $width * 0.13, $height)
      $graphics.DrawLine($track, $width * 0.64, $height * 0.69, $width * 0.87, $height)
      for ($i = 0; $i -lt 6; $i++) {
        $y = $height * (0.75 + $i * 0.045)
        $graphics.DrawLine($track, $width * (0.34 - $i * 0.025), $y, $width * (0.66 + $i * 0.025), $y)
      }
      $track.Dispose()
    }
    martial {
      for ($i = 0; $i -lt 7; $i++) {
        $x = $width * (0.08 + $i * 0.14)
        $bamboo = [System.Drawing.Pen]::new((Get-Color $palette[2] 130), [Math]::Max(2, $width * 0.009))
        $graphics.DrawLine($bamboo, $x, $height * 0.35, $x + ($random.NextDouble() - 0.5) * 20, $height)
        $bamboo.Dispose()
      }
      $blade = [System.Drawing.Pen]::new($accent, [Math]::Max(2, $width * 0.012))
      $graphics.DrawLine($blade, $width * 0.2, $height * 0.48, $width * 0.76, $height * 0.34)
      $graphics.DrawLine($blade, $width * 0.69, $height * 0.33, $width * 0.75, $height * 0.37)
      $blade.Dispose()
    }
    { $_ -in 'academy', 'royal' } {
      $tower = [System.Drawing.SolidBrush]::new($near)
      for ($i = 0; $i -lt 4; $i++) {
        $x = $width * (0.17 + $i * 0.2)
        $h = $height * (0.18 + $random.NextDouble() * 0.12)
        $graphics.FillRectangle($tower, $x, $height * 0.64 - $h, $width * 0.1, $h)
        Fill-Polygon $graphics $near ([float[]]@(
          ($x - $width * 0.015), ($height * 0.64 - $h),
          ($x + $width * 0.05), ($height * 0.64 - $h - $width * 0.09),
          ($x + $width * 0.115), ($height * 0.64 - $h)
        ))
        $window = [System.Drawing.SolidBrush]::new((Get-Color $palette[2] 190))
        $graphics.FillRectangle($window, $x + $width * 0.035, $height * 0.58 - $h, $width * 0.03, $height * 0.06)
        $window.Dispose()
      }
      $tower.Dispose()
    }
    { $_ -in 'ice', 'sea' } {
      for ($i = 0; $i -lt 5; $i++) {
        $wave = [System.Drawing.Pen]::new((Get-Color $palette[2] (90 + $i * 20)), [Math]::Max(2, $width * 0.01))
        $y = $height * (0.68 + $i * 0.055)
        $graphics.DrawArc($wave, -$width * 0.2, $y, $width * 1.4, $height * 0.16, 5, 170)
        $wave.Dispose()
      }
    }
    bakery {
      $shop = [System.Drawing.SolidBrush]::new($near)
      $graphics.FillRectangle($shop, $width * 0.17, $height * 0.43, $width * 0.66, $height * 0.33)
      $awning = [System.Drawing.SolidBrush]::new($accent)
      $graphics.FillRectangle($awning, $width * 0.24, $height * 0.51, $width * 0.52, $height * 0.13)
      $awning.Dispose()
      for ($i = 0; $i -lt 3; $i++) {
        $bun = [System.Drawing.SolidBrush]::new($accent)
        $graphics.FillEllipse($bun, $width * (0.28 + $i * 0.17), $height * 0.68, $width * 0.1, $height * 0.08)
        $bun.Dispose()
      }
      $shop.Dispose()
    }
    science {
      $device = [System.Drawing.SolidBrush]::new($near)
      $graphics.FillRectangle($device, $width * 0.24, $height * 0.55, $width * 0.52, $height * 0.19)
      $devicePen = [System.Drawing.Pen]::new($accent, [Math]::Max(2, $width * 0.012))
      $graphics.DrawRectangle($devicePen, $width * 0.24, $height * 0.55, $width * 0.52, $height * 0.19)
      $graphics.DrawLine($devicePen, $width * 0.5, $height * 0.55, $width * 0.5, $height * 0.35)
      $graphics.DrawArc($devicePen, $width * 0.38, $height * 0.27, $width * 0.24, $height * 0.24, 200, 140)
      $devicePen.Dispose()
      $device.Dispose()
    }
    { $_ -in 'haunted', 'horror' } {
      $house = [System.Drawing.SolidBrush]::new($near)
      Fill-Polygon $graphics $near ([float[]]@(
        ($width * 0.18), ($height * 0.52), ($width * 0.5), ($height * 0.32),
        ($width * 0.82), ($height * 0.52), ($width * 0.77), ($height * 0.78),
        ($width * 0.23), ($height * 0.78)
      ))
      $graphics.FillRectangle($house, $width * 0.25, $height * 0.51, $width * 0.5, $height * 0.27)
      $window = [System.Drawing.SolidBrush]::new((Get-Color $palette[2] 180))
      $graphics.FillRectangle($window, $width * 0.34, $height * 0.58, $width * 0.1, $height * 0.1)
      $graphics.FillRectangle($window, $width * 0.57, $height * 0.58, $width * 0.1, $height * 0.1)
      $graphics.FillRectangle($window, $width * 0.46, $height * 0.67, $width * 0.09, $height * 0.11)
      $window.Dispose()
      $house.Dispose()
    }
    cat {
      $cat = [System.Drawing.SolidBrush]::new($near)
      $graphics.FillEllipse($cat, $width * 0.34, $height * 0.49, $width * 0.32, $width * 0.28)
      Fill-Polygon $graphics $near ([float[]]@(
        ($width * 0.36), ($height * 0.58), ($width * 0.39), ($height * 0.43),
        ($width * 0.48), ($height * 0.55)
      ))
      Fill-Polygon $graphics $near ([float[]]@(
        ($width * 0.52), ($height * 0.55), ($width * 0.62), ($height * 0.43),
        ($width * 0.65), ($height * 0.58)
      ))
      $graphics.FillEllipse($cat, $width * 0.28, $height * 0.68, $width * 0.44, $height * 0.2)
      $cat.Dispose()
      $eye = [System.Drawing.SolidBrush]::new($accent)
      $graphics.FillEllipse($eye, $width * 0.42, $height * 0.59, $width * 0.025, $width * 0.025)
      $graphics.FillEllipse($eye, $width * 0.56, $height * 0.59, $width * 0.025, $width * 0.025)
      $eye.Dispose()
    }
    archive {
      $shelf = [System.Drawing.SolidBrush]::new($near)
      $graphics.FillRectangle($shelf, $width * 0.2, $height * 0.4, $width * 0.6, $height * 0.38)
      for ($row = 0; $row -lt 3; $row++) {
        $y = $height * (0.45 + $row * 0.1)
        for ($col = 0; $col -lt 5; $col++) {
          $book = [System.Drawing.SolidBrush]::new((Get-Color $palette[2] (100 + (($col + $row) % 3) * 50)))
          $graphics.FillRectangle($book, $width * (0.24 + $col * 0.105), $y, $width * 0.07, $height * 0.075)
          $book.Dispose()
        }
      }
      $shelf.Dispose()
    }
  }

  if ($prompt -match '(?i)peta|buku|surat|catatan|arsip|peta') {
    $paper = [System.Drawing.SolidBrush]::new((Get-Color '#D4C69F' 210))
    $graphics.FillRectangle($paper, $width * 0.18, $height * 0.78, $width * 0.64, $height * 0.14)
    $paper.Dispose()
    $ink = [System.Drawing.Pen]::new((Get-Color $palette[1] 180), [Math]::Max(1, $width * 0.006))
    for ($i = 0; $i -lt 5; $i++) {
      $x = $width * (0.25 + $i * 0.09)
      $graphics.DrawLine($ink, $x, $height * 0.81, $x + $width * 0.04, $height * 0.89)
    }
    $ink.Dispose()
  }
  elseif ($prompt -match '(?i)jam|lonceng|waktu') {
    $clock = [System.Drawing.Pen]::new($accent, [Math]::Max(2, $width * 0.012))
    $graphics.DrawEllipse($clock, $width * 0.68, $height * 0.14, $width * 0.17, $width * 0.17)
    $graphics.DrawLine($clock, $width * 0.765, $height * 0.225, $width * 0.765, $height * 0.18)
    $graphics.DrawLine($clock, $width * 0.765, $height * 0.225, $width * 0.81, $height * 0.245)
    $clock.Dispose()
  }
  elseif ($prompt -match '(?i)kunci|liontin|kompas') {
    $key = [System.Drawing.Pen]::new($accent, [Math]::Max(2, $width * 0.015))
    $graphics.DrawEllipse($key, $width * 0.73, $height * 0.2, $width * 0.1, $width * 0.1)
    $graphics.DrawLine($key, $width * 0.78, $height * 0.3, $width * 0.64, $height * 0.42)
    $graphics.DrawLine($key, $width * 0.68, $height * 0.39, $width * 0.71, $height * 0.43)
    $key.Dispose()
  }

  $heroX = [float]($width * (0.33 + $random.NextDouble() * 0.34))
  $heroY = [float]($height * (0.91 + $random.NextDouble() * 0.04))
  $heroRatio = if ($cover) { 0.39 } else { 0.34 }
  $heroScale = [float]($height * $heroRatio)
  $heroShade = Get-Color '#080D1B'
  Draw-Hero $graphics $heroX $heroY $heroScale $heroShade $accent

  $vignette = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(80, 5, 8, 20), [Math]::Max(2, $width * 0.025))
  $graphics.DrawRectangle($vignette, 0, 0, $width, $height)
  $vignette.Dispose()
}

$generated = 0
$skipped = 0
foreach ($match in $assetMatches) {
  $relativePath = if ($match.Groups['cover'].Success) {
    $match.Groups['cover'].Value
  } else {
    $match.Groups['chapter'].Value
  }
  if ($relativePath -eq 'assets/novel_covers/kota_yang_mengingat_nama.png') {
    $skipped++
    continue
  }
  if ($relativePath -match '^assets/story_illustrations/kota_yang_mengingat_nama_bab_0[1-5]\.png$') {
    $skipped++
    continue
  }
  if ($relativePath -match '^assets/story_illustrations/peta_tanpa_nama_bab_0[5-8]\.jpg$') {
    $skipped++
    continue
  }

  $outputPath = Join-Path $root ($relativePath -replace '/', '\')
  if ((Test-Path $outputPath) -and -not $Force) {
    $skipped++
    continue
  }
  if ($Preview) {
    Write-Output $relativePath
    continue
  }

  $codeStart = $promptText.IndexOf('```text', $match.Index + $match.Length)
  if ($codeStart -lt 0) { throw "Prompt block not found for $relativePath" }
  $promptStart = $codeStart + 7
  $codeEnd = $promptText.IndexOf('```', $promptStart)
  if ($codeEnd -lt 0) { throw "Prompt block is not closed for $relativePath" }
  $prompt = $promptText.Substring($promptStart, $codeEnd - $promptStart)
  $titleMatch = [regex]::Match($prompt, 'Novel "([^"]+)"')
  $storyTitle = if ($titleMatch.Success) { $titleMatch.Groups[1].Value } else { $relativePath }
  $theme = Get-Theme $storyTitle
  $hash = [System.Security.Cryptography.SHA256]::Create().ComputeHash(
    [System.Text.Encoding]::UTF8.GetBytes($relativePath + $prompt)
  )
  $seed = [BitConverter]::ToInt32($hash, 0) -band 0x7fffffff
  $random = [System.Random]::new($seed)
  $isCover = $relativePath.StartsWith('assets/novel_covers/')
  $width = if ($isCover) { 480 } else { 360 }
  $height = if ($isCover) { 720 } else { 480 }
  $bitmap = [System.Drawing.Bitmap]::new($width, $height)
  $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
  $graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
  $graphics.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
  Draw-Scene $graphics $width $height $theme $prompt $random $isCover
  $directory = Split-Path -Parent $outputPath
  if (-not (Test-Path $directory)) { New-Item -ItemType Directory -Path $directory | Out-Null }
  $bitmap.Save($outputPath, [System.Drawing.Imaging.ImageFormat]::Png)
  $graphics.Dispose()
  $bitmap.Dispose()
  $generated++
  if ($Limit -gt 0 -and $generated -ge $Limit) { break }
}

Write-Output "Generated $generated unique images; skipped $skipped existing assets."
