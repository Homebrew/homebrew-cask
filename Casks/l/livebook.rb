cask "livebook" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.19.13"
  sha256 arm:          "7790fdfdd437f9e3fe0afcf556b0a161034efc2b44e2b6866e7b249657c48cd5",
         intel:        "667d3040549cf28cf39da5bde2712d0d0b43091faf86c6547a97c5d5166bfa95",
         arm64_linux:  "efdfb194ae2fa7653f548aa46f76ef44e28fd2b2f13fa36d89ed122183eec80a",
         x86_64_linux: "5429858bc66cc402a847acffefb6e9c69ab276626a26cb002bc608a7c6b310b7"

  on_macos do
    app "Livebook.app"

    zap trash: [
      "~/Library/Application Support/livebook",
      "~/Library/Logs/Livebook.log",
    ]
  end
  on_linux do
    app_image "Livebook-linux-#{arch}.AppImage", target: "Livebook.AppImage"

    zap trash: [
      "~/.local/share/livebook",
      "~/.local/share/Livebook",
    ]
  end

  url "https://github.com/livebook-dev/livebook/releases/download/v#{version}/Livebook-#{os}-#{arch}.#{url_end}"
  name "Livebook"
  desc "Code notebooks for Elixir developers"
  homepage "https://livebook.dev/"

  auto_updates true
  conflicts_with cask: "livebook@nightly"
end
