class Kelp < Formula
  desc "Many namespaces. One command. Bulk Kubernetes namespace management built on Helm"
  homepage "https://github.com/kelp-k8s/kelp"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-darwin-arm64.tar.gz"
      sha256 "eed7365c2fe35815744f49314da1d0fbd646037780e6dd35cecb4dbd00408e10"
    else
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-darwin-amd64.tar.gz"
      sha256 "33bf71b9fbb258f2bed69a4f7e0f52dcf7086ff5bc33ae6ac0eb208c90a5ca3b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-linux-arm64.tar.gz"
      sha256 "1811c5cc71c7cc9cc81003277769cadeef794b61fcf0a670daf3d66eb761b078"
    else
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-linux-amd64.tar.gz"
      sha256 "71b278cd4b34a181fa0f13bbea2838b30347af0130d85d5536e3ec205c40091d"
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
