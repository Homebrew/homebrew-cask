cask "wezterm@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/wezterm/wezterm/releases/download/nightly/WezTerm-macos-nightly.zip"
  name "WezTerm"
  desc "GPU-accelerated cross-platform terminal emulator and multiplexer"
  homepage "https://wezterm.org/"

  conflicts_with cask: "wezterm"
  depends_on :macos

  # Move "WezTerm-macos-<date>/WezTerm.app" out of the subfolder
  rename "WezTerm-*/WezTerm.app", "WezTerm.app"

  app "WezTerm.app"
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

  zap trash: "~/Library/Saved Application State/com.github.wez.wezterm.savedState"

  caveats <<~EOS
    To enable shell integration, add this to your ~/.zshrc or ~/.bashrc:
      source #{HOMEBREW_PREFIX}/etc/profile.d/wezterm.sh
  EOS
end
