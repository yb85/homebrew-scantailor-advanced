class Scantailor < Formula
  desc "Scantailor (Advanced) : bookscan images processor"
  homepage "https://github.com/scantailor-advanced/scantailor-advanced"

  url "https://github.com/scantailor-advanced/scantailor-advanced/archive/refs/tags/v1.2.1.tar.gz"
  sha256 "9eb20238378151e32055f8f5c6d67cf0b4c93b77eba3f11266656879c41ac009"
  version "1.2.1"

  head "https://github.com/scantailor-advanced/scantailor-advanced.git"

  depends_on "boost"
  depends_on "qt6"
  depends_on "libtiff"
  depends_on "libpng"
  depends_on "jpeg"
  depends_on "zlib"
  depends_on "cmake" => :build

  def install
    vtag="#release@#{version} (build #{Time.now.utc.strftime("%Y%m%d")})"
    if build.head?
      vtag = "#master@#{version} (build #{Time.now.utc.strftime("%Y%m%d")})"
    end
    if File.file?("version.h.in")
      ohai "Setting versioning tag to #{vtag}"
      inreplace "version.h.in", /#define VERSION "([^"]*)"/, "#define VERSION \"\\1#{vtag}\""
    elsif File.file?("version.h")
      ohai "Setting versioning tag to #{vtag}"
      inreplace "version.h", /#define VERSION "([^"]*)"/, "#define VERSION \"\\1#{vtag}\""
    end

    inreplace "src/foundation/Proximity.h", "#include <limits>", "#include <limits>\n#include <algorithm>"
    inreplace "src/core/Utils.h", "#include <QString>", "#include <QString>\n#include <QObject>"

    mkdir "build" do
      system "cmake", "..", *std_cmake_args
      system "make"
      system "make", "install"
    end
  end
end
