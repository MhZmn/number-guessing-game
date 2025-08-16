minimum_number, maximum_number, hidden_number = 1, 100
hidden_number = rand(minimum_number..maximum_number)
number_of_tries = 7

puts
puts "I'm thinking of a number between #{minimum_number} and #{maximum_number}."
puts "You have #{number_of_tries} tries to guess it."

number_of_tries.times do |i|
  print "Your guess (or 'q' to quit): "
  users_guess = gets.to_i
  if users_guess == hidden_number
    puts "🎉 Correct in 3 tries! The number was #{hidden_number}."
    puts
    print "Play again(y/n): "
    play_agait_user_input = gets.chomp
    case play_agait_user_input.downcase
    when "y"
      number_of_tries = 7
      next
    when "n"
      puts "Thanks for playing!"
      break
    end

  elsif users_guess > hidden_number
    puts "Too High."
  else
    puts "Too Low."
  end
  tries_left = number_of_tries - (i + 1)
  unless tries_left <= 0
    puts "Guesses: #{users_guess} | Tires left: #{tries_left}"
  else
    puts "Out of tries — the number was #{hidden_number}."
  end
end
