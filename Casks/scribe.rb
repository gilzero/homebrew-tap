cask "scribe" do
  version "0.1.7"
  sha256 "6ffc2afd943c239038b986335520cc8569be80981c884ea122dac8ed3b434519"

  url "https://scribe-updates.weiming.ai/v1/releases/#{version}/download"
  name "Scribe"
  desc "Local-first macOS voice dictation and meeting notes app"
  homepage "https://scribe-updates.weiming.ai/"

  livecheck do
    url "https://scribe-updates.weiming.ai/v1/releases/latest"
    strategy :json do |json|
      json.dig("data", "version")
    end
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "Scribe.app"
  binary "#{appdir}/Scribe.app/Contents/Helpers/scribe"

  zap trash: [
    "~/Library/Application Support/ai.weiming.scribe",
    "~/Library/Caches/ai.weiming.scribe",
    "~/Library/Preferences/ai.weiming.scribe.plist",
  ]
end
