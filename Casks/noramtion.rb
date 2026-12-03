cask "noramtion" do
  version "0.1.0"
  sha256 "2290a306d5be8925a87b6b0e336f84a87f79db7bc1508cb754422185b725f537"

  url "https://github.com/Erige005/noramtion/releases/download/v#{version}/NoRAMtion-#{version}.zip"
  name "NoRAMtion"
  desc "Native, lightweight Notion client"
  homepage "https://github.com/Erige005/noramtion"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "NoRAMtion.app"

  zap trash: [
    "~/Library/Application Support/NoRAMtion",
    "~/Library/Caches/NoRAMtion",
  ]
end
