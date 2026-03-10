require 'rails_helper'

RSpec.describe Expense, type: :model do
  describe "validations" do
    let(:category) { Category.create!(name: "Food") }

    it "rejects future dates" do
      expense = Expense.new(
        description: "Future expense",
        amount: 100,
        date: Date.tomorrow,
        category: category
      )

      expect(expense.valid?).to be false
      expect(expense.errors[:date]).to include("cannot be in the future")
    end

    it "accepts today's date" do
      expense = Expense.new(
        description: "Today's expense",
        amount: 100,
        date: Date.today,
        category: category
      )

      expect(expense.valid?).to be true
    end

    it "accepts past dates" do
      expense = Expense.new(
        description: "Past expense",
        amount: 100,
        date: Date.yesterday,
        category: category
      )

      expect(expense.valid?).to be true
    end
  end
end
