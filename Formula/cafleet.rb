class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.38.0.tar.gz"
  sha256 "7f4332efc84440b9f07f837db91b1b3f6d0a638701977da361d5645f4b6c1a82"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.38.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "d1686553f5a83882e37665770559b0e8b4e666c8c01d1d6b4b14628eaa3118ff"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "7cbd10181beb1371a5b8cd9f23eba388f2e318d6b5d2360eb584c2d9a10723e5"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "4b2dd7135b79c61a7786354647edc0396656fb094c435523345967820ba0dc18"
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
