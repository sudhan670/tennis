class CreateMatches < ActiveRecord::Migration[8.1]
  def change
    create_table :matches do |t|
      t.bigint :opponent1_id
      t.bigint :opponent2_id
      t.bigint :result

      t.timestamps
    end
  end
end
