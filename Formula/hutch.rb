class Hutch < Formula
  desc "Your lightweight RabbitMQ companion"
  homepage "https://github.com/kkrypt0nn/hutch"
  url "https://github.com/kkrypt0nn/hutch/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f9db3a954f72b6e948ae00fa0805343370c04b711ffe47d121648c2ac1c4eac4"
  license "MIT"

  bottle do
    root_url "https://github.com/kkrypt0nn/homebrew-tap/releases/download/hutch-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "8f47d1b527ff01724bf57fb7e27cda9426bb5bbe82da624e6588662295d184e5"
    sha256 cellar: :any,                 x86_64_linux: "5a44ffb437af66eae24430dd97a69ea1cdf96af16a716537de96cab1278b95f3"
  end

  depends_on "go" => :build

  resource "rabbit-hole" do
    url "https://github.com/kkrypt0nn/rabbit-hole/archive/dd9c82735b67a91f6a122ed0968f2d4a531420a3.tar.gz"
    sha256 "6c48a21e13dce17eca45d35709ed1b82a0c5023b2aacf231b1a4b98ce1817150"
  end

  def install
    resource("rabbit-hole").stage do
      (buildpath/"third_party/rabbit-hole").install Dir["*"]
    end

    ldflags = %W[
      -s
      -w
      -X github.com/kkrypt0nn/hutch/internal/buildinfo.Version=#{version}
      -X github.com/kkrypt0nn/hutch/internal/buildinfo.BuildDate=#{time.iso8601}
    ].join(" ")
    system "go", "build", *std_go_args(ldflags:), "main.go"
  end

  test do
    system bin/"hutch", "-version"
  end
end
