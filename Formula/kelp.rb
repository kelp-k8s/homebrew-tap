class Kelp < Formula
  desc "Many namespaces. One command. Bulk Kubernetes namespace management built on Helm"
  homepage "https://github.com/kelp-k8s/kelp"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-darwin-arm64.tar.gz"
      sha256 "ca607cd26a84ca41256437e6ccd656061ccddced02ff427250b39acff2f37873"
    else
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-darwin-amd64.tar.gz"
      sha256 "da8f85dc033fba33bf82e081775a169b3e35de6c31de158a16e72d4daa01b793"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-linux-arm64.tar.gz"
      sha256 "bb74616b1eea8ef3570c2d4323f34637ec62037cd04c1c3b5c99f5900f931eae"
    else
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-linux-amd64.tar.gz"
      sha256 "36efd0ab28e1e2bf25d3340135b8578bff6a5afb5dce06d114b2a54768043e48"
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
