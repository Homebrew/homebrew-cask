cask "doubao-cli" do
  version "2.42.1"
  sha256 "59fab1660d7cbad3d291d6b91fbaba1c9f388a1091656b770fe1a9686663c947"

  url "https://lf-flow-web-cdn.doubao.com/obj/flow-doubao/doubao_cli/#{version}/doubao-cli-#{version}-darwin-arm64-signed-signed.tar.gz"
  name "Doubao CLI"
  desc "Command-line interface for Doubao AI"
  homepage "https://www.doubao.com/work/docs/zh-cn/doubao-cli"

  livecheck do
    url "https://registry.npmjs.org/@bytedance/doubao-cli/-/doubao-cli-#{version}.tgz"
    strategy :npm
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "doubao-cli-#{version}-darwin-arm64/doubao"

  uninstall script: {
    executable: "doubao-cli-#{version}-darwin-arm64/doubao",
    args:       ["--service-stop"],
  }

  zap trash: [
        "~/Library/.iphonems",
        "~/Library/Application Support/doubao_cli",
        "~/Library/Preferences/doubao.plist",
      ],
      rmdir: "~/Doubao"
end
