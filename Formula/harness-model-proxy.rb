class HarnessModelProxy < Formula
  desc "Provider and model proxy for harness"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.72.tar.gz"
  sha256 "b80bbeb1bdce8cbeddcc906d97254401543207ac768dc857ae27b9646b62c6d6"
  version "0.5.72"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.72"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "ebdd6ceb2001ca621bb208feb543d14beba3ebfbf4db54d61f56f6471a70694f"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "5d6c2ac6eb89dbc744d30ccfc450c9946ea531cd8a58e080b34bbb4431ae2f9c"
    sha256 cellar: :any,                 x86_64_linux: "1b639d4c985a1164d7fe3ef14fc38596906878f1b3ec58a35eccb869c6a02f2a"
  end

  depends_on "go" => :build

  def install
    ENV["GOWORK"] = "off"
    ldflags = %W[
      -s -w
      -X harness/internal/buildinfo.Version=v#{version}
    ]
    system "go", "build", "-trimpath", "-ldflags", ldflags.join(" "), "-o", bin/"harness-model-proxy", "./cmd/harness-model-proxy"
    doc.install "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match "harness-model-proxy v#{version}", shell_output("#{bin}/harness-model-proxy --version")
  end
end
