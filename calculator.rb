# frozen_string_literal: true

class Calculator
    puts "Simple Calculator"
    puts "Enter first number:"
    num1 = gets.chomp.to_f
    puts "Enter an operator (+, -, *, /):"
    operator = gets.chomp
    puts "Enter second number:"
    num2 = gets.chomp.to_f

    case operator
    when "+"
      puts "Result: #{num1.to_i + num2.to_i}"
    when "-"
      puts "Result: #{num1.to_i - num2.to_i}"
    when "*"
      puts "Result: #{num1.to_i * num2.to_i}"
    when "/"
      if num2 != 0
        puts "Result: #{num1 / num2}"
      else
        puts "Error: Division by zero!"
      end
    else
      puts "Invalid operator!"
    end
  end



