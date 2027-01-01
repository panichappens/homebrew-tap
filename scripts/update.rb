# frozen_string_literal: true

# Run with the latest release tag and the directory downloaded by gh.
# Only version and SHA-256 may change automatically. Keep cask code local.
require "openssl"

tag, directory = ARGV
pattern = /\A(?:0|[1-9]\d*)(?:\.(?:0|[1-9]\d*)){2}\z/
version = tag.to_s.delete_prefix("v")
abort "Expected a stable vMAJOR.MINOR.PATCH tag" unless tag == "v#{version}" && version.match?(pattern)
cask = File.expand_path("../Casks/yatt.rb", __dir__)
source = File.read(cask)
current = source.scan(/^  version "([0-9.]+)"$/).flatten
hashes = source.scan(/^  sha256 "([a-f0-9]{64})"$/).flatten
abort "Review the cask manually" unless current.one? && hashes.one?
old = current.first
abort "Refusing a downgrade" if (version.split(".").map(&:to_i) <=> old.split(".").map(&:to_i)).negative?
abort "Pass a directory with the release assets" unless directory

name = "yatt-#{version}-arm64.dmg"
image = File.binread(File.join(directory, name))
digest = OpenSSL::Digest::SHA256.hexdigest(image)
checksum = File.read(File.join(directory, "#{name}.sha256")).strip
abort "Invalid checksum" unless checksum == "#{digest}  #{name}"
abort "The published version was modified" if version == old && digest != hashes.first

# Public Sparkle Ed25519 key from yatt's Info.plist, encoded as SubjectPublicKeyInfo.
# Key rotation requires a reviewed change here.
public_key = OpenSSL::PKey.read("MCowBQYDK2VwAyEAp0lZPA76efY5btJ2QEx4Ot8i0hKU7ByvjV9spuT8mwo=".unpack1("m0"))
feed = File.binread(File.join(directory, "appcast.xml"))
body, separator, trailer = feed.rpartition("<!-- sparkle-signatures:")
metadata = trailer.match(/\A\s*edSignature: (\S+)\s+length: (\d+)\s*-->\s*\z/)
abort "Invalid feed metadata" unless !separator.empty? && metadata && body.bytesize == metadata[2].to_i
abort "Invalid feed signature" unless public_key.verify(nil, metadata[1].unpack1("m0"), body)
url = "https://github.com/panichappens/yet-another-tiny-terminal/releases/download/#{tag}/#{name}"
abort "Unexpected update URL" unless body.scan(/<enclosure\b[^>]*\burl="([^"]+)"/).flatten == [url]
signatures = body.scan(/sparkle:edSignature="([^"]+)"/).flatten
abort "Invalid installer signature" unless signatures.one? && public_key.verify(nil, signatures.first.unpack1("m0"), image)

puts "Verified #{tag} and #{name}"
exit if version == old

updated = source.sub(%(version "#{old}"), %(version "#{version}"))
updated.sub!(%(sha256 "#{hashes.first}"), %(sha256 "#{digest}"))
File.write(cask, updated)
