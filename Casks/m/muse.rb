cask "muse" do
  version "4.0"
  sha256 :no_check

  # The endpoint both declares the asset and answers with its download URL, so
  # `url` and `sign_url` are the same. Included for API review only: `GET`
  # currently answers `{"error":"not_eligible"}` with a `403`, so this wiring
  # cannot be installed or verified until it is reachable.
  url "https://muse.ai/api/hatch/app-download/mac",
      using:     :url_sign,
      sign_url:  "https://muse.ai/api/hatch/app-download/mac",
      sign_path: "url"
  name "Muse"
  desc "AI assistant for managing tasks, projects, and long-term goals"
  homepage "https://muse.ai/"

  auto_updates true
  depends_on macos: :sonoma

  app "Muse.app"

  uninstall quit: "com.meta.endo"

  zap trash: [
    "~/Library/Application Support/com.meta.endo",
    "~/Library/Caches/com.meta.endo",
    "~/Library/HTTPStorages/com.meta.endo",
    "~/Library/Preferences/com.meta.endo.plist",
    "~/Library/WebKit/com.meta.endo",
  ]
end
