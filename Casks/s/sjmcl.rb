cask "sjmcl" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: ".dmg", linux: "_portable"

  version "1.5.0"
  sha256 arm:          "9632965cdfaf908fa4562821eda0e8d541e25d2ee68a14c03127575b73a65ca2",
         intel:        "f1ab5d9239d28357a2088940532d2702d9d353b8f016f53306f95f7720c9d667",
         arm64_linux:  "cd9480b2a67291c97fdcc24640ede28a0d32409f0cdb203100dbbd040c4cf1e0",
         x86_64_linux: "7f5ae1d4f9c85df7bd44608090225be938b0276a2335e3f00d174a2f7463dc53"

  on_macos do
    app "SJMCL.app"

    zap trash: [
      "~/Library/Application Support/SJMCL",
      "~/Library/Caches/SJMCL",
      "~/Library/Logs/SJMCL",
      "~/Library/WebKit/SJMCL",
    ]
  end
  on_linux do
    binary "SJMCL_#{version}_linux_#{arch}_portable", target: "sjmcl"

    zap trash: [
      "~/.cache/SJMCL",
      "~/.config/SJMCL",
      "~/.local/share/SJMCL",
    ]
  end

  url "https://github.com/UNIkeEN/SJMCL/releases/download/v#{version}/SJMCL_#{version}_#{os}_#{arch}#{url_end}"
  name "SJMCL"
  desc "Minecraft launcher built with the community"
  homepage "https://mc.sjtu.cn/sjmcl/"
end
