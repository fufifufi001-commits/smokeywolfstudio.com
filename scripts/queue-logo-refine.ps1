$ErrorActionPreference = 'Stop'

$variants = @(
  @{
    name = "refine-A-sienna-eye"
    prompt = "Make the wolf eyes glow with a small bright burnt sienna orange color (#B85C1F). Replace the two scattered grey smoke wisps with one single elegant centered smoke curl rising vertically from the top of the wolf head. Keep the wolf head shape, the wordmark text below, and everything else exactly identical."
  },
  @{
    name = "refine-B-sienna-nose"
    prompt = "Add a small bright burnt sienna orange glow around the wolf's nose tip. Replace the two scattered grey smoke wisps with one single elegant centered smoke curl rising vertically from the top of the wolf head. Make the wordmark uppercase bold SMOKEY WOLF in solid black. Keep everything else exactly identical."
  }
)

foreach ($v in $variants) {
  $seed = Get-Random -Maximum 999999999
  $wf = Get-Content "C:\Users\DELL\Downloads\image_qwen_image_edit_2511.json" -Raw | ConvertFrom-Json
  $wf."41".inputs.image = "sw_logo_base.png"
  $wf."83".inputs.image = "sw_logo_base.png"
  $wf."170:151".inputs.prompt = $v.prompt
  $wf."170:149".inputs.prompt = ""
  $wf."170:169".inputs.seed = $seed
  $wf."9".inputs.filename_prefix = "sw_$($v.name)"
  $body = @{ prompt = $wf } | ConvertTo-Json -Depth 20
  $r = Invoke-WebRequest -Uri "http://127.0.0.1:8188/prompt" -Method POST -Body $body -ContentType "application/json" -UseBasicParsing
  $j = $r.Content | ConvertFrom-Json
  Write-Output "$($v.name) -> $($j.prompt_id) seed $seed"
}
