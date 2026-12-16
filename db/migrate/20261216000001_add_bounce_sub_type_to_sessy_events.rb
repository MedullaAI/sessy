class AddBounceSubTypeToSessyEvents < ActiveRecord::Migration[8.1]
  def change
    add_column :sessy_events, :bounce_sub_type, :string
  end
end
