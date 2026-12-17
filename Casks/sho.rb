cask "sho" do
  version "1.0.1"
  sha256 "ba423ee380532c4e9d17fcc12c13bdfaa2ee8a4db271a9ca653a11a385d3a936"

  url "https://github.com/Erige005/sho/releases/download/v#{version}/Sho-mac-universal.dmg"
  name "Sho"
  desc "Quiet, monochrome room for writing novels"
  homepage "https://github.com/Erige005/sho"

  depends_on macos: ">= :monterey"

  app "Sho.app"

  zap trash: [
    "~/Library/Application Support/Sho",
    "~/Library/Preferences/com.sho.Sho.plist",
  ]

  caveats <<~EOS
    Sho is not notarized. If macOS refuses to open it, install with:
      brew install --cask --no-quarantine sho
  EOS
end
