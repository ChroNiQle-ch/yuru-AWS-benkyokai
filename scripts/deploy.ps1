param(
  [Parameter(Mandatory=$true)][string]$BucketName,
  [Parameter(Mandatory=$false)][string]$DistributionId
)

# AWS CLI が設定されていることを前提
Write-Host "Syncing ./site -> s3://$BucketName"
aws s3 sync .\site s3://$BucketName --delete --acl public-read

if ($DistributionId) {
  Write-Host "Invalidating CloudFront distribution $DistributionId"
  aws cloudfront create-invalidation --distribution-id $DistributionId --paths "/*" | ConvertFrom-Json | Write-Host
}

Write-Host "Done."
