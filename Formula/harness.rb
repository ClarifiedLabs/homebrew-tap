class Harness < Formula
  desc "Tool-using LLM harness CLI"
  homepage "https://github.com/ClarifiedLabs/harness"
  url "https://github.com/ClarifiedLabs/harness/archive/refs/tags/v0.5.73.tar.gz"
  sha256 "7f60f8e008b79df571269388dd93ba16c9d348775461296f4658ec25e34712ff"
  version "0.5.73"
  license "MIT"

  bottle do
    root_url "https://github.com/ClarifiedLabs/harness/releases/download/v0.5.73"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "2ae65374f32ced554b905a4dd34c138262581da973cbbf64ad9c57b8cbcad887"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "c6155e7c7379a04dd06ed225a64f19475b37164bc288b3b34637d569388c5f29"
    sha256 cellar: :any,                 x86_64_linux: "e5d6ec809b51a9eab137d39a34eb6981125c7c4fb13e3f64fc1be7888f4ed354"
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
