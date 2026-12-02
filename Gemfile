source 'https://rubygems.org'

gem 'jekyll'

# Windows has no system time-zone database; needed for `timezone:` in _config.yml
gem 'tzinfo-data'

# Transitive dependencies pinned to a minimum patched version for known CVEs.
# Remove the pin once the parent gem's own dependency floor catches up.
gem 'json', '>= 2.21.2'      # CVE-2026-71847: UAF in JSON::ResumableParser#partial_value
                             # (supersedes the >= 2.19.9 pin for CVE-2026-54696)
gem 'loofah', '>= 2.25.3'    # GHSA-h6v6-rg66-fqj4, GHSA-m3x9-938q-5767, GHSA-345x-3rq2-jfrm,
                             # GHSA-mf2j-8f84-cc9q, GHSA-jcff-cj73-4w4f, GHSA-p9wj-w8xq-vjx6
                             # (supersedes the >= 2.25.2 pin)
gem 'nokogiri', '>= 1.19.5'  # GHSA-3w22-6jfg-527w, GHSA-4p39-36wj-23h4, GHSA-v995-44v6-5fqm
gem 'activesupport', '>= 8.1.4.1' # GHSA-8474-xrp6-wh69 (DoS), GHSA-2w9f-fxwj-w2qf (XSS)
gem 'addressable', '>= 2.9.1'     # GHSA-qq38-m9mg-xjj5, GHSA-8gmh-2hhj-2hv9, and template ReDoS fixes
gem 'crass', '>= 1.0.8'           # GHSA-pq4g-8rxf-4g29 (CVE-2026-116695)

# Core plugins that directly affect site building
group :jekyll_plugins do
    gem 'jekyll-archives-v2'
    gem 'jekyll-cache-bust'
    gem 'jekyll-email-protect'
    gem 'jekyll-feed'
    gem 'jekyll-get-json'
    gem 'jekyll-imagemagick'
    gem 'jekyll-jupyter-notebook'
    gem 'jekyll-link-attributes'
    gem 'jekyll-minifier'
    gem 'jekyll-paginate-v2'
	gem 'jekyll-regex-replace'
    gem 'jekyll-scholar'
    gem 'jekyll-sitemap'
    gem 'jekyll-socials'
    gem 'jekyll-tabs'
    gem 'jekyll-terser', :git => "https://github.com/RobertoJBeltran/jekyll-terser.git"
    gem 'jekyll-toc'
    gem 'jekyll-twitter-plugin'
    gem 'jemoji'

    gem 'classifier-reborn'  # used for content categorization during the build
end

# Gems for development or external data fetching (outside :jekyll_plugins)
group :other_plugins do
    # css_parser >= 3.0.0 fixes CVE-2026-53727 (SSRF / local file disclosure in
    # read_remote_file). The fix was not backported to 1.x or 2.x. The gem
    # jekyll-3rd-party-libraries was removed from :jekyll_plugins because its
    # `css_parser (< 2.0)` ceiling blocked this upgrade; the vendored
    # _plugins/download-3rd-party.rb provides the equivalent functionality.
    # css_parser >= 3.4 requires Ruby >= 3.3 (CI workflows use the latest Ruby 3.3.x).
    # >= 3.3.0 also fixes GHSA-w3mx-4vv9-hjpg (incomplete fix of the above) and
    # GHSA-84w7-hpvm-rxx2 (ReDoS in expand_shorthand!).
    gem 'css_parser', '>= 3.3.0'
    gem 'feedjira'
    gem 'httparty'
    gem 'observer'       # used by jekyll-scholar
    gem 'ostruct'        # used by jekyll-twitter-plugin
    # gem 'terser'         # used by jekyll-terser
    # gem 'unicode_utils' -- should be already installed by jekyll
    # gem 'webrick' -- should be already installed by jekyll
end
