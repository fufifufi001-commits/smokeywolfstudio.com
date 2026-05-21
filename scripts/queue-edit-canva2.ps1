$ErrorActionPreference = 'Stop'

$variants = @(
  @{
    name = "A-warm-on-white"
    prompt = "Recolor the image. Make the wolf head silhouette pure ink black. The smoke wisps should be a mix of charcoal gray and warm burnt sienna orange glow accents. The text 'Smokey Wolf' below the wolf must be bright solid white, bold and clearly readable. Replace the dark blue background with a pure clean white background. Keep the exact composition, the smoke shape and wolf form unchanged."
  },
  @{
    name = "B-warm-on-dark"
    prompt = "Recolor the image. Make the wolf head silhouette pure ink black with subtle warm sienna orange glowing edges along the smoke wisps. Keep the dark navy background but make it slightly warmer. The text 'Smokey Wolf' below must be bright pure white, bold and clearly readable. Keep the exact composition, the smoke shape and wolf form unchanged."
  }
)

foreach ($v in $variants) {
  $seed = Get-Random -Maximum 999999999

  # Load template
  $wf = Get-Content "C:\Users\DELL\Downloads\image_qwen_image_edit_2511.json" -Raw | ConvertFrom-Json

  # Patch: both image inputs point to the Canva logo
  $wf."41".inputs.image = "smokeywolf_canva2.png"
  $wf."83".inputs.image = "smokeywolf_canva2.png"

  # Patch: prompt
  $wf."170:151".inputs.prompt = $v.prompt
  $wf."170:149".inputs.prompt = ""   # reference (negative) stays empty

  # Patch: seed + filename
  $wf."170:169".inputs.seed = $seed
  $wf."9".inputs.filename_prefix = "sw_edit_$($v.name)"

  $body = @{ prompt = $wf } | ConvertTo-Json -Depth 20
  $r = Invoke-WebRequest -Uri "http://127.0.0.1:8188/prompt" -Method POST -Body $body -ContentType "application/json" -UseBasicParsing
  $j = $r.Content | ConvertFrom-Json
  Write-Output "$($v.name) -> $($j.prompt_id) (seed $seed)"
}
