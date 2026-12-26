cask "ithildin" do
  version "1.0.0"

  on_macos do
    on_intel do
      url "https://github.com/eruallhigh/ithildin/releases/download/v#{version}/ithildin_#{version}_darwin_amd64.tar.gz"
      sha256 "bccfc268c0527e370a441ecb9ff07db7529fdc49c1a3b007e838fa21c982"
    end
    on_arm do
      url "https://github.com/eruallhigh/ithildin/releases/download/v#{version}/ithildin_#{version}_darwin_arm64.tar.gz"
      sha256 "bd678f674c6b6f906f32d78b10be2953a3e5e0cd611d29b19cb3b39f4e571e33"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/eruallhigh/ithildin/releases/download/v#{version}/ithildin_#{version}_linux_amd64.tar.gz"
      sha256 "0d23c81a0fa92419e6aa42d7ec9dd1e5f0fd93bd20216f7f2a358d8226cebb35"
    end
    on_arm do
      url "https://github.com/eruallhigh/ithildin/releases/download/v#{version}/ithildin_#{version}_linux_arm64.tar.gz"
      sha256 "8c7fbb3e77a9d773dfe0c67966b902f80b28053ca329deb90c868554195b5737"
    end
  end

  name "ithildin"
  desc "Operational blast-radius analysis and guardrails for Terraform, OpenTofu & Kubernetes PRs"
  homepage "https://github.com/eruallhigh/ithildin"

  binary "ithildin"

  postflight do
    if OS.mac? && system_command("/usr/bin/which", args: ["xattr"]).exit_status == 0
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/ithildin"]
    end
  end

  zap trash: []
end
