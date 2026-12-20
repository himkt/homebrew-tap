class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.42.0.tar.gz"
  sha256 "bf6fe1b0be55c46360fb755b0b4fc65359332047cbc6695f87e61c13d2c5a111"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.42.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "2b0d0aa0c880be4e587eefb888401603a2f39749575aaa86dbbf7fb51635cf30"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6e1a9506bc163ffd823c45c7a2503d5897da0d7e79bc8417ed22cccd91d02643"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "677a07b005345aa988cdfa404c3d48c1d36001b5f71c55c81fef2ebf9dd96e9e"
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
