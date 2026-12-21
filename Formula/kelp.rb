class Kelp < Formula
  desc "Many namespaces. One command. Bulk Kubernetes namespace management built on Helm"
  homepage "https://github.com/kelp-k8s/kelp"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-darwin-arm64.tar.gz"
      sha256 "6160e6610e576fa833f77b294452090e21af3196ecb386e1d97b5cbdeb059f30"
    else
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-darwin-amd64.tar.gz"
      sha256 "29efb0991d1ce0558e541b8a587941ce0fc7650b891f5ee72c414067e25c4c54"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-linux-arm64.tar.gz"
      sha256 "1162917b813b2f04e17ec2887fbce1c8f43568c6fa4272e07c6864bb44c0ba09"
    else
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-linux-amd64.tar.gz"
      sha256 "04bb732dfb484d2f1d9e7bfcf5c1cf0cf766309efc4e5563d7d20ec9bf076fbc"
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
