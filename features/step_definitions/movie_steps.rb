Given("I am on the Rotten Potatoes home page") { visit movies_path }
Then("I should be on the Rotten Potatoes home page") { expect(current_path).to eq movies_path }
Then("I should be on the Create New Movie page") { expect(current_path).to eq new_movie_path }
When("I follow {string}") { |link| click_link link }
When("I fill in {string} with {string}") { |field, value| fill_in field, with: value }
When("I select {string} from {string}") { |value, select_box| select value, from: select_box }
When("I press {string}") { |button| click_button button }
Then("I should see {string}") { |text| expect(page).to have_content(text) }

Then("I should see {string} before {string}") do |e1, e2|
  expect(page.body).to match(/#{e1}.*#{e2}/m)
end

Given("the following movies exist:") do |table|
  table.hashes.each { |movie| Movie.create!(movie) }
end