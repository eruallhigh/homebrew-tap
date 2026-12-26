cask "ithildin" do
  version "1.0.1"

  on_macos do
    on_intel do
      url "https://github.com/eruallhigh/ithildin/releases/download/v#{version}/ithildin_#{version}_darwin_amd64.tar.gz"
      sha256 "3069c987df735ac669962970927c3b95b0b80e93c79afb90e3f8e4ccbababdc5"
    end
    on_arm do
      url "https://github.com/eruallhigh/ithildin/releases/download/v#{version}/ithildin_#{version}_darwin_arm64.tar.gz"
      sha256 "4903cdf26b893bef578e3cbaafb38d281637b6b67cae37540ea212f986f40919"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eruallhigh/ithildin/releases/download/v#{version}/ithildin_#{version}_linux_amd64.tar.gz"
      sha256 "47a3ad916f2dcbced6ce27121b805fe6266daa85c39e35d3efb9e4cde43328b3"
    end
    on_arm do
      url "https://github.com/eruallhigh/ithildin/releases/download/v#{version}/ithildin_#{version}_linux_arm64.tar.gz"
      sha256 "4e069f077962a3acbc6e00a7becb8a7e649ebbe87b1aedff7b711cd59e68abe6"
    end
  end

  name "ithildin"
  desc "Operational blast-radius analysis and guardrails for Terraform, OpenTofu & Kubernetes PRs"
  homepage "https://eruallhigh.github.io/ithildin/"

  binary "ithildin"

  postflight do
    if OS.mac? && system_command("/usr/bin/which", args: ["xattr"]).exit_status == 0
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/ithildin"]
    end
  end

  zap trash: []
end
