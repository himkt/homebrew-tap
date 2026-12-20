class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.40.2.tar.gz"
  sha256 "756c2a29a783e4e66ba9ec7d5db44c9884be93ac56adbf470fc4d3fb7d551d56"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.40.2"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "79db4d5ec284c2cad0ae9d15584b97d2faa63bb041fdf9e6591c87cd11889fd6"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ef9354e6e6d61bb44f0bbc0f2c45407ab1f421dfce17de0ba5560486f86cafa3"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "f6e549e5fb3e5b8a05d5c4e41c970be299c92f70f98f10876068008d8d3902ef"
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
