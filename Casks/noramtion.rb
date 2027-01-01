cask "noramtion" do
  version "0.2.1"
  sha256 "84154b8203041c8bfa2b7df3e0e32b94dccbfdcb8a224dbff2ff2c2f2d4c5d1e"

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
