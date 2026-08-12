# frozen_string_literal: true

class RebrandProductNameToToptechHelpdesk < ActiveRecord::Migration[8.0]
  def up
    return unless Setting.exists?(name: 'product_name')

    Setting.set('product_name', 'TopTech Helpdesk')
  end

  def down
    return unless Setting.exists?(name: 'product_name')

    Setting.set('product_name', 'Zammad Helpdesk')
  end
end
