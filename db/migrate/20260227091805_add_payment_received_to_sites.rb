class AddPaymentReceivedToSites < ActiveRecord::Migration[7.0]
  def change
    add_column :sites, :payment_received, :decimal
  end
end
