cask "wezterm" do
  version "20240203-110809,5046fc22"
  sha256 "e77388cad55f2e9da95a220a89206a6c58f865874a629b7c3ea3c162f5692224"

  url "https://github.com/wezterm/wezterm/releases/download/#{version.csv.first}-#{version.csv.second}/WezTerm-macos-#{version.csv.first}-#{version.csv.second}.zip"
  name "WezTerm"
  desc "GPU-accelerated cross-platform terminal emulator and multiplexer"
  homepage "https://wezterm.org/"

  livecheck do
    url :url
    regex(/^(\d+(?:[.-]\d+)+)-(\h+)$/i)
    strategy :github_latest do |json, regex|
      json["tag_name"]&.scan(regex)&.map { |match| "#{match[0]},#{match[1]}" }
    end
  end

  conflicts_with cask: "wezterm@nightly"
  depends_on :macos

  app "WezTerm-macos-#{version.csv.first}-#{version.csv.second}/WezTerm.app"
  %w[
    wezterm
    wezterm-gui
    wezterm-mux-server
    strip-ansi-escapes
  ].each do |tool|
    binary "#{appdir}/WezTerm.app/Contents/MacOS/#{tool}"
  end
  binary "#{appdir}/WezTerm.app/Contents/Resources/wezterm.sh",
         target: "#{HOMEBREW_PREFIX}/etc/profile.d/wezterm.sh"
  bash_completion "#{appdir}/WezTerm.app/Contents/Resources/shell-completion/bash", target: "wezterm"
  zsh_completion "#{appdir}/WezTerm.app/Contents/Resources/shell-completion/zsh", target: "_wezterm"
  fish_completion "#{appdir}/WezTerm.app/Contents/Resources/shell-completion/fish", target: "wezterm.fish"

  zap trash: [
    "~/.local/share/wezterm",
    "~/Library/Application Support/wezterm",
    "~/Library/Saved Application State/com.github.wez.wezterm.savedState",
  ]

  caveats <<~EOS
    To enable shell integration, add this to your ~/.zshrc or ~/.bashrc:
      source #{HOMEBREW_PREFIX}/etc/profile.d/wezterm.sh
  EOS
end
