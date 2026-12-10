cask "gwscli" do
  arch arm:   on_system_conditional(macos: "_silicon", linux: "_arm64"),
       intel: on_system_conditional(macos: "_intel")
  os macos: "macos", linux: "linux"

  version :latest
  sha256 :no_check

  on_macos do
    depends_on macos: :ventura
  end

  url "https://dl.google.com/workspace-cli/#{os}#{arch}/gwscli"
  name "Google Workspace CLI"
  desc "Command-line interface for Google Workspace"
  homepage "https://developers.google.com/workspace/guides/workspace-cli"

  container type: :naked

  binary "gwscli"

  zap trash: [
    "~/.config/gwscli",
    "~/.local/share/gwscli",
    "~/Library/Application Support/gwscli",
  ]
end
