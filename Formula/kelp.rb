class Kelp < Formula
  desc "Many namespaces. One command. Bulk Kubernetes namespace management built on Helm"
  homepage "https://github.com/kelp-k8s/kelp"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-darwin-arm64.tar.gz"
      sha256 "bc28ed82713518648b8048215e2585c1b26c46f24ab3b33565773fed5c5c938a"
    else
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-darwin-amd64.tar.gz"
      sha256 "7c64ba179113e75a00c02ece755a305cef29b1bcc32008e48299f269c6d82b97"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-linux-arm64.tar.gz"
      sha256 "ad80165cd894168198d2c0e7f517a55d23cee43260cdd47d3ed3d97b56ed6dfc"
    else
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-linux-amd64.tar.gz"
      sha256 "cdf9e9e531ff65261cbe84c2fab51144e906fb35126d114163009dc3fce87868"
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
