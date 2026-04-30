class AddCheckConstraintsToKittens < ActiveRecord::Migration[8.1]
  def change
    add_check_constraint :kittens, "age >= 1 AND age <= 10", name: "age_check"
    add_check_constraint :kittens, "cuteness >= 1 AND cuteness <= 10", name: "cuteness_check"
    add_check_constraint :kittens, "softness >= 1 AND softness <= 10", name: "softness_check"
  end
end
