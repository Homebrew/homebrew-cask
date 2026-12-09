cask "sshfs-mac" do
  version "3.7.7"
  sha256 "d261be0a7450eb19c144f6da6f7046a17e83bf94844e6f89f0a708cca0917720"

  url "https://github.com/libfuse/sshfs/releases/download/sshfs-#{version}/sshfs-#{version}.pkg"
  name "SSHFS"
  desc "Network filesystem client to connect to SSH servers"
  homepage "https://github.com/libfuse/sshfs/"

  # Not every GitHub release provides a file for macOS, so we check multiple
  # recent releases instead of only the "latest" release.
  livecheck do
    url :url
    regex(/^sshfs[._-]v?(\d+(?:\.\d+)+)\.pkg$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        release["assets"]&.map do |asset|
          match = asset["name"]&.match(regex)
          next if match.blank?

          match[1]
        end
      end.flatten
    end
  end

  depends_on cask: "macfuse"
  depends_on macos: :monterey

  pkg "sshfs-#{version}.pkg"

  uninstall pkgutil: "io.macfuse.installer.components.sshfs"

  zap :not_required
end
