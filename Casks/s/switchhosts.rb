cask "switchhosts" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "5.0.4"
  sha256 arm:          "3cc349624efd805306fb7fd1870fffcd41f8b42ad64fa105cf7f9cd3d73c70fa",
         intel:        "29e06bc6bdfb0237e3ae056447c52b378533e8eeef608f23963aa865ab374e9e",
         arm64_linux:  "ef4e927c2aad7288ba9bf98e2ca178f662890125c2aa04f1838333298830c703",
         x86_64_linux: "d915177f27dbca42b44e7c0f79655eca0af3ecc17e5c5312cc856892985ce92f"

  on_macos do
    app "SwitchHosts.app"

    zap trash: [
      "~/.SwitchHosts",
      "~/Library/Application Support/SwitchHosts",
      "~/Library/Caches/net.oldj.switchhosts",
      "~/Library/Logs/net.oldj.switchhosts",
      "~/Library/Preferences/SwitchHosts.plist",
      "~/Library/Saved Application State/SwitchHosts.savedState",
      "~/Library/WebKit/net.oldj.switchhosts",
    ]
  end
  on_linux do
    app_image "SwitchHosts-#{version}-linux-#{arch}.AppImage", target: "SwitchHosts.AppImage"

    zap trash: [
      "~/.cache/net.oldj.switchhosts",
      "~/.config/net.oldj.switchhosts",
      "~/.local/share/net.oldj.switchhosts",
      "~/.SwitchHosts",
    ]
  end

  url "https://github.com/oldj/SwitchHosts/releases/download/v#{version}/SwitchHosts-#{version}-#{os}-#{arch}.#{url_end}"
  name "SwitchHosts"
  desc "App to switch hosts"
  homepage "https://switchhosts.vercel.app/"

  livecheck do
    url :url
    regex(/^SwitchHosts[._-]v?(\d+(?:\.\d+)+)[._-]#{os}[._-]#{arch}\.#{url_end}$/i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end
end
