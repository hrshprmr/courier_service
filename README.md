# Courier Service - EverestEngineering Challenge

## How to run
bundle install
bundle exec rspec
ruby main.rb < input.txt

Input format:
base_delivery_cost number_of_packages
PKG1 weight distance offer_code
...
number_of_vehicles max_speed max_carriable_weight

Output:
pkg_id discount total_cost estimated_delivery_time_in_hours

