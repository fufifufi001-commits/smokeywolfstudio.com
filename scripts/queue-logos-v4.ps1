# Logo v4 — Middle ground: clean vector wolf marks with character
$ErrorActionPreference = 'Stop'

$base = "flat vector logo of a wolf head, modern brand mark for an indie software studio, clearly recognizable as a wolf with ears snout eyes and muzzle, built from clean simple geometric shapes about 10 to 15 flat polygons, isolated on pure white background, no shadows no gradients no texture no fur detail, professional logo design quality like a modern indie studio mark or app icon, single mark centered, square 1:1, no text no letters, sharp clean vector edges"

$concepts = @(
  @{
    name = "v4-1-geo-front"
    pos  = "$base, front facing wolf head looking directly at viewer, geometric stylization with sharp angular planes, solid ink black silhouette filled, with two small burnt sienna orange triangle accents inside the ears, two small white eye dots, like a refined geometric indie studio brand mark"
  },
  @{
    name = "v4-2-flat-side"
    pos  = "$base, wolf head in side profile facing right, flat solid ink black silhouette with one or two negative space cuts suggesting ear inner shape and eye, single burnt sienna orange dot for the eye, modern flat vector logo style like GitLab or Mozilla style brand mark"
  },
  @{
    name = "v4-3-shapes-stack"
    pos  = "$base, front view wolf head built from overlapping flat geometric shapes in two colors only, solid ink black for the main face and ears, solid burnt sienna orange shapes for the inner ears and muzzle accent, like a contemporary design studio mascot in flat polygonal vector style"
  },
  @{
    name = "v4-4-origami"
    pos  = "$base, origami style wolf head, folded paper aesthetic, polygonal with clean fold lines, solid ink black main shape with one burnt sienna orange triangular accent panel, modern geometric vector logo, refined indie studio mark"
  },
  @{
    name = "v4-5-thick-outline"
    pos  = "$base, wolf head in three quarter angle, drawn with bold thick black outlines about 8 pixels stroke weight, with flat solid burnt sienna orange fill in the inner ears and around the eyes, eyes are simple round dots, modern flat vector logo, clear and friendly indie studio brand mark, like a thoughtful modern animal logo"
  },
  @{
    name = "v4-6-soft-geometric"
    pos  = "$base, front view wolf head with slightly rounded geometric shapes, friendly modern style, solid warm ink black with subtle burnt sienna orange accent on the snout tip, two simple eyes, two pointed ears, balanced symmetric face, modern indie game studio mark style, clean and approachable"
  }
)

$neg = "photographic, realistic fur, 3D render, complex shading, gradient, glow effect, smoke, rainbow colors, multiple bright colors, blue green purple, esports gaming style, mascot illustration, cartoon, sketch, watercolor, painted, low quality, jpeg artifacts, text, letters, frame, border, busy details, ornate, tribal, tattoo style"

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
