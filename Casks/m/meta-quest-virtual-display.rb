cask "meta-quest-virtual-display" do
  version "119.0.0.2.108,29606997835629038"
  sha256 "05d927249047b52032952d8ac41b2acc0bb0328ad64e5798ac10b97ad3ed2fec"

  url "https://securecdn.oculus.com/binaries/download/?id=#{version.csv.second}"
  name "Meta Quest Virtual Display"
  name "Meta Quest Remote Desktop"
  desc "Remote desktop companion app for Meta Quest headsets"
  homepage "https://www.meta.com/quest/"

  livecheck do
    url "https://www.oculus.com/download_app/?id=7248432555245552"
    regex(%r{/binaries/download/.*?[?&]id=(\d+)}i)
    strategy :header_match do |headers, regex|
      binary_id = headers["location"]&.[](regex, 1)
      next unless binary_id

      app_version = strategy_matches(
        :extract_plist,
        url: "https://securecdn.oculus.com/binaries/download/?id=#{binary_id}",
      ).values.max
      next unless app_version

      "#{app_version},#{binary_id}"
    end
  end

  depends_on macos: :ventura

  app "Meta Quest Virtual Display.app"

  uninstall launchctl: "com.meta.mqrd.launcher",
            quit:      "com.meta.virtualdesktop"

  zap trash: [
    "~/Library/Application Scripts/com.meta.virtualdesktop.FileProvider",
    "~/Library/Application Scripts/V9WTTPBFK9.com.meta.virtualdesktop",
    "~/Library/Application Support/Meta Quest Remote Desktop",
    "~/Library/Application Support/Oculus Remote Desktop",
    "~/Library/Caches/com.meta.virtualdesktop",
    "~/Library/Caches/com.oculus.xr2dsd",
    "~/Library/Containers/com.meta.virtualdesktop.FileProvider",
    "~/Library/Group Containers/V9WTTPBFK9.com.meta.virtualdesktop",
    "~/Library/HTTPStorages/com.meta.virtualdesktop",
    "~/Library/Preferences/com.meta.virtualdesktop.plist",
    "~/Library/Preferences/com.oculus.remotedesktop.plist",
    "~/Library/Preferences/com.oculus.xr2ds.remotedesktop.plist",
    "~/Library/Preferences/com.oculus.xr2dsd.plist",
    "~/Library/Preferences/com.oculus.xr2dsd.telemetry",
    "~/Library/Saved Application State/com.meta.virtualdesktop.savedState",
  ]
end
