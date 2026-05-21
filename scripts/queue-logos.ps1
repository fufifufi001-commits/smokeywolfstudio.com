# Queue 4 logo generation workflows to ComfyUI
$ErrorActionPreference = 'Stop'

$prompts = @(
  @{
    name = "geometric-wolf"
    pos = "minimalist vector logo for an indie software studio called Smokey Wolf, a geometric wolf head built from sharp angular lines, single line weight, two triangular pointed ears, an inverted diamond face shape, two tiny dot eyes, one small burnt sienna orange accent on the snout, flat design, no shadows no gradients, centered on a warm bone cream background, ink black strokes, swiss design Linear Vercel aesthetic, square 1:1 vector crispness, isolated logo mark, white space around"
  },
  @{
    name = "sw-monogram"
    pos = "bold modern monogram logo featuring the letters S and W for Smokey Wolf Studio, sharp grotesk typography, the W letterform has triangular peaks resembling wolf ears, solid ink black letters on warm bone cream background, one small burnt sienna orange dot accent in corner, flat vector style no gradients no shadows, generous negative space, software studio brand identity, square format, isolated centered"
  },
  @{
    name = "moon-wolf"
    pos = "minimal vector logo, a perfect thin circle representing a full moon, with a small geometric wolf head silhouette overlapping the lower interior edge, solid ink black on warm bone cream background, one tiny burnt sienna orange ember dot outside the circle, flat modern poetic design, no shadows or gradients, square format, lots of negative space, software studio mark, isolated"
  },
  @{
    name = "wordmark"
    pos = "typographic logo wordmark for Smokey Wolf Studio, the words SMOKEY WOLF large at top in bold modern grotesk uppercase, the word STUDIO smaller below in lighter weight uppercase, solid ink black letters on warm bone cream background, one small burnt sienna orange geometric accent mark, crisp vector lettering, no shadows no gradients, software studio brand mark, square format, generous spacing"
  }
)

$neg = "blurry, photographic, 3D render, realistic, illustration, painted, watercolor, photo, person, face, fur texture, complex background, busy, cluttered, low quality, jpeg artifacts, gradient, glow, neon"

$results = @()

foreach ($p in $prompts) {
  $seed = Get-Random -Maximum 999999999
  $wf = @{
    "1" = @{
      class_type = "CheckpointLoaderSimple"
      inputs = @{ ckpt_name = "QWEN\Qwen-Rapid-AIO-NSFW-v23.safetensors" }
    }
    "2" = @{
      class_type = "CLIPTextEncode"
      inputs = @{ text = $p.pos; clip = @("1", 1) }
    }
    "3" = @{
      class_type = "CLIPTextEncode"
      inputs = @{ text = $neg; clip = @("1", 1) }
    }
    "4" = @{
      class_type = "EmptyLatentImage"
      inputs = @{ width = 1024; height = 1024; batch_size = 1 }
    }
    "5" = @{
      class_type = "KSampler"
      inputs = @{
        seed = $seed
        steps = 8
        cfg = 1.0
        sampler_name = "euler"
        scheduler = "simple"
        denoise = 1.0
        model = @("1", 0)
        positive = @("2", 0)
        negative = @("3", 0)
        latent_image = @("4", 0)
      }
    }
    "6" = @{
      class_type = "VAEDecode"
      inputs = @{ samples = @("5", 0); vae = @("1", 2) }
    }
    "7" = @{
      class_type = "SaveImage"
      inputs = @{ filename_prefix = "smokeywolf_$($p.name)"; images = @("6", 0) }
    }
  }

  $body = @{ prompt = $wf } | ConvertTo-Json -Depth 12
  $r = Invoke-WebRequest -Uri "http://127.0.0.1:8188/prompt" -Method POST -Body $body -ContentType "application/json" -UseBasicParsing
  $j = $r.Content | ConvertFrom-Json
  Write-Output "$($p.name) -> $($j.prompt_id) (seed $seed)"
  $results += @{ name = $p.name; id = $j.prompt_id }
}

$results | ConvertTo-Json | Out-File "D:\smokeywolf-site\scripts\queue-result.json" -Encoding utf8
