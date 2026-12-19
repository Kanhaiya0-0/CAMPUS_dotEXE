# Static server with HTTP Range support. Run:  powershell -ExecutionPolicy Bypass -File .\server.ps1
$root = [IO.Path]::GetFullPath((Split-Path -Parent $MyInvocation.MyCommand.Path))
$port = 8080
$mime = @{
  '.html'='text/html; charset=utf-8'; '.htm'='text/html; charset=utf-8'; '.css'='text/css'; '.js'='text/javascript'
  '.json'='application/json'; '.mp3'='audio/mpeg'; '.png'='image/png'; '.jpg'='image/jpeg'; '.svg'='image/svg+xml'; '.ico'='image/x-icon'
}
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$port/")
$listener.Start()
Write-Host "Serving $root at http://localhost:$port/  (Ctrl+C to stop)"
try {
  while ($listener.IsListening) {
    $ctx = $listener.GetContext(); $req = $ctx.Request; $res = $ctx.Response
    try {
      $rel = [Uri]::UnescapeDataString($req.Url.AbsolutePath.TrimStart('/'))
      if ($rel -eq '') { $rel = 'index.html' }
      $file = [IO.Path]::GetFullPath((Join-Path $root $rel))
      if (-not $file.StartsWith($root) -or -not (Test-Path -LiteralPath $file -PathType Leaf)) {
        $res.StatusCode = 404
        $b = [Text.Encoding]::UTF8.GetBytes('404 Not Found'); $res.OutputStream.Write($b, 0, $b.Length)
      } else {
        $ext = [IO.Path]::GetExtension($file).ToLower()
        $res.ContentType = if ($mime.ContainsKey($ext)) { $mime[$ext] } else { 'application/octet-stream' }
        $res.Headers.Add('Accept-Ranges', 'bytes')
        $fs = [IO.File]::Open($file, 'Open', 'Read', 'ReadWrite')
        try {
          $len = $fs.Length; $start = 0; $end = $len - 1
          $rh = $req.Headers['Range']
          if ($rh -and $rh -match 'bytes=(\d*)-(\d*)') {
            if ($Matches[1] -ne '') {
              $start = [long]$Matches[1]
              if ($Matches[2] -ne '') { $end = [Math]::Min([long]$Matches[2], $len - 1) }
            } elseif ($Matches[2] -ne '') {
              $start = [Math]::Max(0, $len - [long]$Matches[2])
            }
            if ($start -gt $end -or $start -ge $len) {
              $res.StatusCode = 416; $res.Headers.Add('Content-Range', "bytes */$len"); $res.Close(); continue
            }
            $res.StatusCode = 206
            $res.Headers.Add('Content-Range', "bytes $start-$end/$len")
          }
          $remaining = $end - $start + 1
          $res.ContentLength64 = $remaining
          $null = $fs.Seek($start, 'Begin')
          $buf = New-Object byte[] 65536
          while ($remaining -gt 0) {
            $n = $fs.Read($buf, 0, [int][Math]::Min($buf.Length, $remaining))
            if ($n -le 0) { break }
            $res.OutputStream.Write($buf, 0, $n); $remaining -= $n
          }
        } finally { $fs.Dispose() }
      }
    } catch { }  # client aborted (common with audio seeking)
    finally { try { $res.Close() } catch { } }
  }
} finally { $listener.Stop() }
