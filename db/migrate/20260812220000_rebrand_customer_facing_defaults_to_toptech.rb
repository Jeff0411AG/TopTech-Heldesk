# frozen_string_literal: true

class RebrandCustomerFacingDefaultsToToptech < ActiveRecord::Migration[8.0]
  LEGACY_FOOTER = %r{<(?<tag>div|p)><i><a href="https://zammad\.com">Zammad</a>, your customer support system</i></\k<tag>>}

  def up
    rebrand_translations
    rebrand_default_triggers
    rebrand_example_resources
    Rails.cache.clear
  end

  def down
    # Product branding is intentionally not reverted.
  end

  private

  def rebrand_translations
    require Rails.root.join('lib/toptech_branding')
    ToptechBranding.rebrand_translations!
  end

  def rebrand_default_triggers
    Trigger.find_each do |trigger|
      email = trigger.perform['notification.email']
      next if !email || !email['body']&.match?(LEGACY_FOOTER)

      email['body'] = email['body'].gsub(LEGACY_FOOTER) do
        "<#{$~[:tag]}><i>TopTech Helpdesk, your customer support system</i></#{$~[:tag]}>"
      end
      trigger.update!(perform: trigger.perform)
    end
  end

  def rebrand_example_resources
    require Rails.root.join('lib/toptech_branding')
    ToptechBranding.rebrand_existing_resources!
  end
end
