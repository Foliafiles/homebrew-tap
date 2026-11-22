cask "folia-files" do
  version "1.5.1"
  sha256 "6bf926cb1d3b2ecb227f768a5ee57cc00783d071ee0d848a6c0bac2450fcedf2"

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
