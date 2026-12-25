cask "orbstack" do
  arch arm: "arm64", intel: "amd64"

  version "2.3.1,25428"
  sha256 arm:   "468bc1e2912913ab8b231b6698d844adfb0254c8f0cf285ae5642b7402f435c9",
         intel: "4b5cdc6690369961d6af3030841df1db9dbd8a560ae36fe1543ea5ddf7dd86b7"

  url "https://cdn-updates.orbstack.dev/#{arch}/OrbStack_v#{version.csv.first}_#{version.csv.second}_#{arch}.dmg"
  name "OrbStack"
  desc "Replacement for Docker Desktop"
  homepage "https://orbstack.dev/"

  livecheck do
    url "https://cdn-updates.orbstack.dev/#{arch}/appcast.new.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel == "stable" }&.nice_version
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "OrbStack.app"
  binary "#{appdir}/OrbStack.app/Contents/MacOS/bin/orb"
  binary "#{appdir}/OrbStack.app/Contents/MacOS/bin/orbctl"
  bash_completion "#{appdir}/OrbStack.app/Contents/Resources/completions/bash/orbctl.bash"
  zsh_completion "#{appdir}/OrbStack.app/Contents/Resources/completions/zsh/_orb"
  zsh_completion "#{appdir}/OrbStack.app/Contents/Resources/completions/zsh/_orbctl"
  fish_completion "#{appdir}/OrbStack.app/Contents/Resources/completions/fish/orbctl.fish"

  postflight_steps do
    run "OrbStack.app/Contents/MacOS/bin/orbctl", args: ["_internal", "brew-postflight"], base: :appdir
  end

  uninstall_postflight_steps do
    remove ".docker/cli-plugins/{docker-buildx,docker-compose}",
           base: :home, symlink_target_contains: "/OrbStack.app/Contents/MacOS/xbin/"
    remove ".local/bin/{docker,docker-compose,docker-credential-osxkeychain,kubectl,orb,orbctl}",
           base: :home, symlink_target_contains: "/.orbstack/bin/"
    remove "/usr/local/bin/{docker,docker-compose,docker-credential-osxkeychain,kubectl,orb,orbctl}",
           sudo: :if_needed, symlink_target_contains: "/OrbStack.app/Contents/MacOS/"
  end

  uninstall quit:   "dev.kdrag0n.MacVirt",
            script: {
              executable: "#{appdir}/OrbStack.app/Contents/MacOS/bin/orbctl",
              args:       ["_internal", "brew-uninstall"],
            }

  zap trash: [
        "~/.docker/buildx/activity/orbstack",
        "~/.docker/buildx/refs/orbstack/orbstack",
        "~/.orbstack",
        "~/Library/Application Scripts/*.dev.orbstack",
        "~/Library/Application Support/CrashReporter/OrbStack Helper_*.plist",
        "~/Library/Caches/dev.kdrag0n.MacVirt",
        "~/Library/Caches/SentryCrash/OrbStack",
        "~/Library/Group Containers/*.dev.orbstack",
        "~/Library/HTTPStorages/dev.kdrag0n.MacVirt",
        "~/Library/HTTPStorages/dev.kdrag0n.MacVirt.binarycookies",
        "~/Library/Preferences/dev.kdrag0n.MacVirt.plist",
        "~/Library/Saved Application State/dev.kdrag0n.MacVirt.savedState",
        "~/Library/WebKit/dev.kdrag0n.MacVirt",
      ],
      rmdir: [
        "~/.docker/buildx/refs/orbstack",
        "~/OrbStack",
      ]

  caveats <<~EOS
    Open the OrbStack app to finish setup.
  EOS
end
