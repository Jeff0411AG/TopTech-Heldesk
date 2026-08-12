# frozen_string_literal: true

class RebrandRemainingTranslationsToToptech < ActiveRecord::Migration[8.0]
  def up
    require Rails.root.join('lib/toptech_branding')
    ToptechBranding.rebrand_translations!
  end

  def down
    # Product branding is intentionally not reverted.
  end
end
