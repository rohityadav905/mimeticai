# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)

ContactType.find_or_create_by(name: 'Mobile')
ContactType.find_or_create_by(name: 'Skype')
ContactType.find_or_create_by(name: 'WeChat')

Plan.find_or_create_by(amount: 0, currency: "usd", interval:"month", name: "Free")
Plan.find_or_create_by(amount: 15, currency: "usd", interval:"month", name: "15$")
Plan.find_or_create_by(amount: 50, currency: "usd", interval:"month", name: "50$")
Plan.find_or_create_by(amount: 1, currency: "usd", interval:"month", name: "Coming Soon")

TeamRole.find_or_create_by(name: "Make admin")
TeamRole.find_or_create_by(name: "Make owner")
TeamRole.find_or_create_by(name: "Make member")