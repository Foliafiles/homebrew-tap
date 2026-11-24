cask "folia-files" do
  version "1.6"
  sha256 "ed5b2abab8f0002862102ca79a87bd3fcef9f9b8ead0c66070f2f5b703baa6f9"

  url "https://foliafiles.com/downloads/Folia-Files-#{version}.dmg"
  name "Folia Files"
  desc "File manager with side-by-side panels, modules and an operations history"
  homepage "https://foliafiles.com/"

  livecheck do
    url "https://foliafiles.com/updates/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Folia Files.app"

  zap trash: [
    "~/Library/Application Support/Folia",
    "~/Library/Caches/es.wonderlink.folia",
    "~/Library/HTTPStorages/es.wonderlink.folia",
    "~/Library/Preferences/es.wonderlink.folia.plist",
    "~/Library/Saved Application State/es.wonderlink.folia.savedState",
  ]
end
