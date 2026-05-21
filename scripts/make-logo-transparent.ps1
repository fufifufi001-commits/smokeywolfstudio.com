$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

$cs = @"
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Imaging;

public static class BgRemove {
  public static Bitmap FloodTransparent(string inputPath, int tolerance) {
    Bitmap src = new Bitmap(inputPath);
    int w = src.Width, h = src.Height;

    // Convert to 32bpp ARGB
    Bitmap dst = new Bitmap(w, h, PixelFormat.Format32bppArgb);
    using (Graphics g = Graphics.FromImage(dst)) g.DrawImage(src, 0, 0);
    src.Dispose();

    BitmapData bd = dst.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadWrite, PixelFormat.Format32bppArgb);
    int stride = bd.Stride;
    int len = stride * h;
    byte[] buf = new byte[len];
    System.Runtime.InteropServices.Marshal.Copy(bd.Scan0, buf, 0, len);

    // Sample corner color
    int ci = 0; // (0,0)
    byte sb = buf[ci], sg = buf[ci+1], sr = buf[ci+2];

    bool[] visited = new bool[w * h];
    Queue<int> q = new Queue<int>();

    // Seed from 4 corners
    int[][] seeds = new int[][] {
      new int[]{0,0}, new int[]{w-1,0}, new int[]{0,h-1}, new int[]{w-1,h-1}
    };
    foreach (var s in seeds) {
      int idx = s[1]*w + s[0];
      if (!visited[idx]) {
        visited[idx] = true;
        q.Enqueue(idx);
      }
    }

    int tol = tolerance;
    int count = 0;
    while (q.Count > 0) {
      int idx = q.Dequeue();
      int x = idx % w;
      int y = idx / w;
      int p = y * stride + x * 4;

      byte b = buf[p], gr = buf[p+1], r = buf[p+2];
      if (Math.Abs(b-sb) > tol || Math.Abs(gr-sg) > tol || Math.Abs(r-sr) > tol) continue;

      // Make transparent
      buf[p+3] = 0;
      count++;

      // 4-neighbors
      if (x > 0 && !visited[idx-1])    { visited[idx-1]=true; q.Enqueue(idx-1); }
      if (x < w-1 && !visited[idx+1])  { visited[idx+1]=true; q.Enqueue(idx+1); }
      if (y > 0 && !visited[idx-w])    { visited[idx-w]=true; q.Enqueue(idx-w); }
      if (y < h-1 && !visited[idx+w])  { visited[idx+w]=true; q.Enqueue(idx+w); }
    }

    System.Runtime.InteropServices.Marshal.Copy(buf, 0, bd.Scan0, len);
    dst.UnlockBits(bd);
    Console.WriteLine("Cleared " + count + " bg pixels");
    return dst;
  }
}
"@

Add-Type -TypeDefinition $cs -ReferencedAssemblies "System.Drawing"

$src = "C:\Users\DELL\Downloads\Smokey Wolf Logo for Mobile Apps.png"
$out = "D:\smokeywolf-site\public\logo.png"

Write-Output "Processing $src ..."
$bmp = [BgRemove]::FloodTransparent($src, 30)
$bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
Write-Output "Saved: $out"
Get-Item $out | Select Name, @{n='KB';e={[int]($_.Length/1KB)}}
