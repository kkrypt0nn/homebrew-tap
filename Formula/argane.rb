class Argane < Formula
  desc "Your Kubernetes pod security detective"
  homepage "https://argane.krypton.ninja"
  url "https://github.com/kkrypt0nn/argane/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "16079612de8f393db88a1c48f261c63e0f85f38e7f601c334266cf27cebb3983"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/kkrypt0nn/homebrew-tap/releases/download/argane-1.1.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "a2242de103573bd24a1004d87d6768ac43f335de24283a0182f3669752d88a5b"
    sha256 cellar: :any,                 x86_64_linux: "fe7b82f38377cf63acfb216489d3cc39dff0dfaf4e954ee773b3503d5d20f836"
  end

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s
      -w
      -X github.com/kkrypt0nn/argane/internal/buildinfo.Version=#{version}
      -X github.com/kkrypt0nn/argane/internal/buildinfo.BuildDate=#{time.iso8601}
    ].join(" ")
    system "go", "build", *std_go_args(ldflags:), "./cmd/argane/main.go"
  end

  test do
    system "#{bin}/argane", "version"
  end
end
