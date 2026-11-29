class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.36.0.tar.gz"
  sha256 "67be3c6b436f5e99743badedf8dbfadd7a8a6a7649143a6fcaf3cb3107454ec4"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.36.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "5a068a094fef5ae66fecf40c234337fcb3c5160588883f3e78c1aae8f6f22c41"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b8a86d6c0cb062de44b25a51cde875196ac42da5b88f1a16773f7bb4f9ebf81d"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "b5f86ae4e85ff81f2a0898446f615da31513cad29cb788d579440b2d67dc254e"
  end

  # mise.toml pins the whole toolchain (node, pnpm, rust, zig), so it is the only build dep
  depends_on "mise" => :build

  def install
    ENV["MISE_DATA_DIR"] = buildpath/".mise/data"
    ENV["MISE_CACHE_DIR"] = buildpath/".mise/cache"
    ENV["MISE_STATE_DIR"] = buildpath/".mise/state"
    ENV["MISE_CONFIG_DIR"] = buildpath/".mise/config"
    ENV["MISE_YES"] = "1"
    system "mise", "trust", "--all"
    system "mise", "install"
    system "mise", "run", "//admin:install"
    system "mise", "run", "//cafleet:build"
    bin.install "cafleet/target/release/cafleet"
  end
end
