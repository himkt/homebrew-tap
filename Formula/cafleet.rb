class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.37.5.tar.gz"
  sha256 "961f8847d3fd7250be2d26a09335c815552179981ec9bffa61c8210227b5f408"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.37.5"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "51c6c81de4eef75d52fd1126a32b3b6cb3ed0d2bc77af667fa0d90134afcfb6d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3f70b1efbc64816d10cedc4db1d0d910db29ac5fb1053dccfa79c9ea503b8911"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "8a0f252ef4d8de3862c9c0bbaa885c702d5f30d70e726f96b91ecf2263d49dbb"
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
