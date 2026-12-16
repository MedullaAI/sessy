class BackfillSessyBounceSubTypes < ActiveRecord::Migration[8.1]
  def up
    Sessy::Event.reset_column_information
    Sessy::Event.event_type_bounce.where(bounce_sub_type: nil).find_each do |event|
      event.update_columns(bounce_sub_type: event.event_data["bounceSubType"])
    end
  end

  def down
  end
end
