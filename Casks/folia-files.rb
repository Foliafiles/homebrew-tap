cask "folia-files" do
  version "1.7"
  sha256 "11be8d6363d8ff3d3710d00ddfc49f43fab55c1ad8f94909e06a800fd6b5a97a"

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
