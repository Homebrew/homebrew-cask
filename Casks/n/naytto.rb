cask "naytto" do
  version "0.1.61"
  sha256 "0d20998548e618399cc83d9099f4bc1104b785e2b4afaedb05139a39ef1b3181"

  url "https://download.naytto.com/mac/production/Naytto-#{version}.zip"
  name "Naytto"
  desc "Remote desktop host for access from a web browser"
  homepage "https://naytto.com/"

  livecheck do
    url "https://download.naytto.com/mac/production/latest.json"
    strategy :json do |json|
      next if json["payload"].blank?

      JSON.parse(json["payload"].unpack1("m0"))["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Naytto.app"
  binary "#{appdir}/Naytto.app/Contents/Helpers/naytto"

  uninstall_preflight_steps do
    if_path_exists "/Library/LaunchDaemons/com.naytto.app.console.plist" do
      run "/bin/echo",
          args:         [
            "Naytto's sign-in screen service can still allow remote access after the app is removed.",
            "To stop it, turn off Sign-in screen access in Naytto Settings. Reinstall the app if needed.",
          ],
          print_stdout: true
    end
  end

  uninstall signal: [["TERM", "com.naytto.app"]]

  zap trash: [
    "~/Library/Application Support/com.naytto.app",
    "~/Library/Application Support/Naytto",
    "~/Library/Caches/com.naytto.app",
    "~/Library/HTTPStorages/com.naytto.app",
    "~/Library/Preferences/com.naytto.app.plist",
  ]
end
