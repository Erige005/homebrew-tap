cask "noramtion" do
  version "0.2.0"
  sha256 "f60371821c11dc3dee8e901d7f75ad31efeeb3ce0cbd1de22a1341a55c5302ee"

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
