class Kelp < Formula
  desc "Many namespaces. One command. Bulk Kubernetes namespace management built on Helm"
  homepage "https://github.com/kelp-k8s/kelp"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-darwin-arm64.tar.gz"
      sha256 "169bfd7d5dc0481b6ed7b556035541cb366a507011822f0bbbe097d7ac9942de"
    else
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-darwin-amd64.tar.gz"
      sha256 "25c2ef75334acab39e749861deb845e3e8f6176cedec3508b0e509016a211f71"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-linux-arm64.tar.gz"
      sha256 "f019fb099f833c9b7e079272012be18fe0352906a1b5a563da1725fe1cdc12ba"
    else
      url "https://github.com/kelp-k8s/kelp/releases/download/v#{version}/kelp-linux-amd64.tar.gz"
      sha256 "f37ea23b681d22531af861cb1b9187cc306f6cc7a4465fbcf3a2bfe578e05f56"
    end
  end

  depends_on "helm"

  def install
    bin.install "kelp"
    generate_completions_from_executable(bin/"kelp", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kelp --version")
  end
end
