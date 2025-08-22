class CreateAccessLogs < ActiveRecord::Migration[7.1]
  def change
    create_table :access_logs do |t|
      t.references :user, null: false, foreign_key: true
      t.string :ip
      t.string :path
      t.string :user_agent

      t.timestamps
    end
  end
end
