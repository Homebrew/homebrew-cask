cask "yandex-cloud-cli" do
  version "1.58.0"
  sha256 :no_check

  url "https://storage.yandexcloud.net/yandexcloud-yc/install.sh"
  name "Yandex Cloud CLI"
  desc "CLI for Yandex Cloud"
  homepage "https://cloud.yandex.com/docs/cli/"

  livecheck do
    url "https://storage.yandexcloud.net/yandexcloud-yc/release/stable"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  installer script: {
    executable: "install.sh",
    args:       ["-i", "#{staged_path}/#{token}", "-r", "/dev/null"],
  }
  binary "yandex-cloud-cli/bin/yc"
  command_wrapper "docker-credential-yc",
                  executable: "#{staged_path}/#{token}/bin/yc",
                  args:       ["--no-user-output", "container", "docker-credential"]
  generate_completions_from_executable "yandex-cloud-cli/bin/yc", "completion"

  uninstall delete: "#{staged_path}/#{token}"

  zap trash: "~/.config/yandex-cloud"
end
