class Kelp < Formula
  desc "Many namespaces. One command. Bulk Kubernetes namespace management built on Helm"
  homepage "https://github.com/kelp-k8s/kelp"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-darwin-arm64.tar.gz"
      sha256 "68c409847f9c5bd123176cf7af7fafaacd3626028ecb8cfcfdbb9898a09aff2e"
    else
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-darwin-amd64.tar.gz"
      sha256 "3beebd9e5ea87222df0a5902195d4c75d75f515eaf28df3f197d5f7bcc06dcea"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-linux-arm64.tar.gz"
      sha256 "70c9420a346d406193074ffa5190a3ba4a39e6fd484d75989b3f6aa72e67fad3"
    else
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-linux-amd64.tar.gz"
      sha256 "333fadb7e715852fa7e96c914096a1f9c4509ac5f8f1c29c1504fdc8a19b2dfa"
    end
  end

  depends_on "helm"

  def install
    bin.install "kelp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kelp --version")
  end
end
