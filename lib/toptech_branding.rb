# frozen_string_literal: true

# Customer-facing branding helpers. Internal class names and compatibility
# variables deliberately remain unchanged so application upgrades keep working.
module ToptechBranding
  module_function

  def rebrand_translations!
    Translation.where('source ILIKE :brand OR target ILIKE :brand OR target_initial ILIKE :brand', brand: '%zammad%').find_each do |translation|
      translation.update_columns(
        target:         translation.target.gsub(/Zammad/i, 'TopTech Helpdesk'),
        target_initial: translation.target_initial.gsub(/Zammad/i, 'TopTech Helpdesk'),
        updated_at:     Time.current,
      )
    end

    Rails.cache.clear
  end

  def rebrand_existing_resources!
    Organization.where(id: 1, name: 'Zammad Foundation').update_all(name: 'TopTech Helpdesk', updated_at: Time.current)
    User.where(id: 2, login: 'nicole.braun@zammad.org').update_all(
      login:      'nicole.braun@toptech.local',
      email:      'nicole.braun@toptech.local',
      updated_at: Time.current,
    )

    Ticket::Article.where('body ILIKE :brand OR "from" ILIKE :brand', brand: '%zammad%').find_each do |article|
      body = article.body
                    .gsub(%r{<p>Explore these links.*?</ul>}m, '<p>Use this example ticket to explore the main functions of TopTech Helpdesk.</p>')
                    .gsub(%r{<p>And don\'t forget.*?</p>}m, '')
                    .gsub(/Zammad Feedback <feedback@zammad\.org>/i, 'TopTech Helpdesk <no-reply@toptech.local>')
                    .gsub(/Zammad/i, 'TopTech Helpdesk')
      article.update!(from: article.from.gsub(/Zammad Feedback <feedback@zammad\.org>/i, 'TopTech Helpdesk <no-reply@toptech.local>'), body: body)
    end

    Trigger.find_each do |trigger|
      email = trigger.perform['notification.email']
      next if !email || !email['body']&.match?(/zammad\.com/i)

      email['body'] = email['body']
                            .gsub(%r{<a href="https://zammad\.com">Zammad</a>}i, 'TopTech Helpdesk')
                            .gsub(/Zammad/i, 'TopTech Helpdesk')
      trigger.update!(perform: trigger.perform)
    end
  end
end
