# frozen_string_literal: true

class Guess
  secret = rand(1..10)
  guess = nil

  puts "Guess a number between 1 and 10"

  until guess == secret
    print "Enter guess: "
    guess = gets.chomp.to_i
    if guess < secret
      puts "Too low!"
    elsif guess > secret
      puts "Too high!"
    else
      puts "Correct! The number was #{secret}."
    end
  end
  end