class Harness < Formula
  desc "Tool-using LLM harness CLI"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.71.tar.gz"
  sha256 "dcda2a1cfae142f103452eea90d5e201cd7e91c2c62eafa8944d6a90792ee026"
  version "0.5.71"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.71"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "62681b4165998b3c42e229386d702ba5f7a60c5acd95a8a93ef7ac6baee19de3"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "8ed81e52a8b098b23754db5561ecf0071e2ea19427b2487377f013ec6eb8b8cd"
    sha256 cellar: :any,                 x86_64_linux: "de625646784a50685c150e8405cd6b0c766e78fd69fbd5ce8adc62e88589ff0f"
  end

  depends_on "go" => :build

  def install
    ENV["GOWORK"] = "off"
    ldflags = %W[
      -s -w
      -X harness/internal/buildinfo.Version=v#{version}
    ]
    system "go", "build", "-trimpath", "-ldflags", ldflags.join(" "), "-o", bin/"harness", "./cmd/harness"
    doc.install "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match "harness v#{version}", shell_output("#{bin}/harness --version")
  end
end
