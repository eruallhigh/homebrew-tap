cask "ithildin" do
  version "1.0.2"

  on_macos do
    on_intel do
      url "https://github.com/eruallhigh/ithildin/releases/download/v#{version}/ithildin_#{version}_darwin_amd64.tar.gz"
      sha256 "06ef5eb7069c1d616de45a3441fe15719e4b25fa5c0688764007684bf1d95fb9"
    end
    on_arm do
      url "https://github.com/eruallhigh/ithildin/releases/download/v#{version}/ithildin_#{version}_darwin_arm64.tar.gz"
      sha256 "08ac87c29ac3669076d876d3e2e4c42eb5a08d8e1b75408b7ac4879c596fffdf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eruallhigh/ithildin/releases/download/v#{version}/ithildin_#{version}_linux_amd64.tar.gz"
      sha256 "32aeb5c3dc8b0704d148ecb1d20e5f26e58a40846b7f2dbaa61163e4878f855d"
    end
    on_arm do
      url "https://github.com/eruallhigh/ithildin/releases/download/v#{version}/ithildin_#{version}_linux_arm64.tar.gz"
      sha256 "f338524c25618daef4e7b474d80ccebfd3253d82daa847304b98edb99b237cae"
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
