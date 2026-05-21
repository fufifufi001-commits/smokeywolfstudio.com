# Logo v2 — Canva #2 konseptini sienna+ink paletinde rafine etmek
$ErrorActionPreference = 'Stop'

$basePrompt = "minimalist professional vector logo for an indie software studio called Smokey Wolf, a stylized wolf head shown in side profile facing right, the silhouette of the wolf formed entirely from swirling smoke wisps and curls, the smoke flows upward and curls into the shape of a pointed wolf ear, sharp snout, and jaw, mostly solid ink black color with warm burnt sienna orange glowing accents along the smoke curls and inner edges, isolated centered on a pure white background, no shadows or background effects, flat vector design with crisp edges, scalable logo brand mark, elegant negative space, no text no letters, single icon only, professional studio identity, square 1:1 composition"

$prompts = @(
  @{ name = "smoke-wolf-A"; pos = "$basePrompt, more emphasis on flowing smoke wisps, the wolf shape barely emerges from the smoke" },
  @{ name = "smoke-wolf-B"; pos = "$basePrompt, the wolf head is more defined and structured, smoke wisps trail behind from the back of the head" },
  @{ name = "smoke-wolf-C"; pos = "$basePrompt, three-quarter view, smoke spirals upward in a single elegant curl forming the entire wolf silhouette, more sienna orange glow visible" },
  @{ name = "smoke-wolf-D"; pos = "$basePrompt, geometric stylization with angular smoke wisps, both wolf ears visible from a frontal-three-quarter angle, balanced symmetric composition" }
)

$neg = "text, letters, words, wordmark, typography, photographic, realistic fur, 3D render, complex background, multiple colors, rainbow, blue, green, cluttered, busy, low quality, jpeg artifacts, gradient background, frame, border, watermark"

foreach ($p in $prompts) {
  $seed = Get-Random -Maximum 999999999
  $wf = @{
    "1" = @{ class_type = "CheckpointLoaderSimple"; inputs = @{ ckpt_name = "QWEN\Qwen-Rapid-AIO-NSFW-v23.safetensors" } }
    "2" = @{ class_type = "CLIPTextEncode"; inputs = @{ text = $p.pos; clip = @("1", 1) } }
    "3" = @{ class_type = "CLIPTextEncode"; inputs = @{ text = $neg; clip = @("1", 1) } }
    "4" = @{ class_type = "EmptyLatentImage"; inputs = @{ width = 1024; height = 1024; batch_size = 1 } }
    "5" = @{ class_type = "KSampler"; inputs = @{
        seed = $seed; steps = 10; cfg = 1.0
        sampler_name = "euler"; scheduler = "simple"; denoise = 1.0
        model = @("1", 0); positive = @("2", 0); negative = @("3", 0); latent_image = @("4", 0)
      } }
    "6" = @{ class_type = "VAEDecode"; inputs = @{ samples = @("5", 0); vae = @("1", 2) } }
    "7" = @{ class_type = "SaveImage"; inputs = @{ filename_prefix = "sw_v2_$($p.name)"; images = @("6", 0) } }
  }

  $body = @{ prompt = $wf } | ConvertTo-Json -Depth 12
  $r = Invoke-WebRequest -Uri "http://127.0.0.1:8188/prompt" -Method POST -Body $body -ContentType "application/json" -UseBasicParsing
  $j = $r.Content | ConvertFrom-Json
  Write-Output "$($p.name) -> $($j.prompt_id) seed $seed"
}
