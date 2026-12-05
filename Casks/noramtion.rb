# Homebrew cask, for the erige005/homebrew-tap repository (Casks/noramtion.rb).
cask "noramtion" do
  version "0.1.1"
  sha256 "a87db9d279a9a51aeeeb5bdc3751ceb3555943cbbede71e5d0426a754f8677d3"

  url "https://github.com/Erige005/noramtion/releases/download/v#{version}/NoRAMtion-#{version}.zip"
  name "NoRAMtion"
  desc "Native, lightweight Notion client"
  homepage "https://github.com/Erige005/noramtion"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "NoRAMtion.app"

  zap trash: [
    "~/Library/Application Support/NoRAMtion",
    "~/Library/Caches/NoRAMtion",
  ]
end
