# Logo v3 — Ultra-minimal vector marks (Vercel/Linear style)
$ErrorActionPreference = 'Stop'

$concepts = @(
  @{
    name = "v3-1-triangle-wolf"
    pos  = "ultra minimal vector logo mark, single isolated geometric symbol, an upward pointing triangle shape with two tiny notches cut into the top creating wolf ear silhouette, flat solid ink black color, on pure white background, no shadows no gradients no texture no detail, modern app icon style like Vercel logo or Linear logo, single shape only, centered, lots of negative space around the mark, vector minimalism, sharp clean edges"
  },
  @{
    name = "v3-2-circle-wolf"
    pos  = "ultra minimal vector logo mark, a single thick circular ring with one small triangular wedge cut at the top representing a wolf ear poking up, single solid ink black color, on pure white background, flat geometric design, no shadows no gradients, single mark, centered, generous negative space, vector minimalism, like a minimal app icon, Linear logo style"
  },
  @{
    name = "v3-3-diamond"
    pos  = "ultra minimal vector logo mark, a single solid black diamond shape (rotated square) with a tiny notch cut at the upper edge suggesting a wolf head silhouette, one small accent dot in burnt sienna orange inside the diamond representing an eye, flat 2D vector design, pure white background, no shadows no gradients no detail, geometric minimalism, modernist brand mark"
  },
  @{
    name = "v3-4-monogram-S"
    pos  = "ultra minimal vector logo mark, a single bold geometric letter S in solid ink black, with the top curve sharpened into a wolf ear point, flat vector design, pure white background, no shadows no gradients, monogram brand mark, generous negative space, modernist sans serif geometry, like a clean app icon"
  },
  @{
    name = "v3-5-curve-wolf"
    pos  = "ultra minimal vector logo mark, a single thick continuous curved line in solid black ink, the curve traces an abstract wolf head profile in one fluid stroke, pure white background, flat 2D vector design, no shadows no gradients no fill, only outline, generous negative space, single stroke logo, like a refined wordmark icon, brand minimalism"
  },
  @{
    name = "v3-6-pure-geometric"
    pos  = "ultra minimal vector logo mark, two solid black triangles pointing upward representing wolf ears, separated by a small gap, one small burnt sienna orange dot below between them representing a snout or eye, on pure white background, completely flat 2D, no shadows no gradients no detail, ultra minimal geometric brand mark, vector design, Vercel logo style simplicity"
  }
)

$neg = "detailed, ornate, complex, busy, cluttered, smoke, fur, realistic, photographic, illustration, drawing, sketch, painted, watercolor, 3D, shaded, gradient, shadow, glow, multiple shapes, decorative, baroque, ornament, text, letters except where specified, low quality, jpeg artifacts, frame, border, background pattern, texture"

foreach ($c in $concepts) {
  $seed = Get-Random -Maximum 999999999
  $wf = @{
    "1" = @{ class_type = "CheckpointLoaderSimple"; inputs = @{ ckpt_name = "QWEN\Qwen-Rapid-AIO-NSFW-v23.safetensors" } }
    "2" = @{ class_type = "CLIPTextEncode"; inputs = @{ text = $c.pos; clip = @("1", 1) } }
    "3" = @{ class_type = "CLIPTextEncode"; inputs = @{ text = $neg; clip = @("1", 1) } }
    "4" = @{ class_type = "EmptyLatentImage"; inputs = @{ width = 1024; height = 1024; batch_size = 1 } }
    "5" = @{ class_type = "KSampler"; inputs = @{
        seed = $seed; steps = 10; cfg = 1.0
        sampler_name = "euler"; scheduler = "simple"; denoise = 1.0
        model = @("1", 0); positive = @("2", 0); negative = @("3", 0); latent_image = @("4", 0)
      } }
    "6" = @{ class_type = "VAEDecode"; inputs = @{ samples = @("5", 0); vae = @("1", 2) } }
    "7" = @{ class_type = "SaveImage"; inputs = @{ filename_prefix = "sw_$($c.name)"; images = @("6", 0) } }
  }
  $body = @{ prompt = $wf } | ConvertTo-Json -Depth 12
  $r = Invoke-WebRequest -Uri "http://127.0.0.1:8188/prompt" -Method POST -Body $body -ContentType "application/json" -UseBasicParsing
  $j = $r.Content | ConvertFrom-Json
  Write-Output "$($c.name) -> $($j.prompt_id) seed $seed"
}
