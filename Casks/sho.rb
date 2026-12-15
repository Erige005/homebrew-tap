cask "sho" do
  version "1.0.0"
  sha256 "4795cff00586665ccdd03bdd741f21ba8eaa6f6a94a3c0766e37e21884049a7c"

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
