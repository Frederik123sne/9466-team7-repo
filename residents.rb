# frozen_string_literal: true

class Resident
    attr_accessor :name, :age, :address

    def initialize(name, age, address)
      @name = name
      @age = age
      @address = address
    end

    def to_s
      "#{@name}, Age: #{@age}, Address: #{@address}"
    end
  end

  residents = []

  loop do
    puts "\n--- Barangay Resident Registration ---"
    puts "1. Add Resident"
    puts "2. View Residents"
    puts "3. Exit"
    print "Choose option: "
    choice = gets.to_i

    case choice
    when 1
      print "Enter name: "
      name = gets.chomp
      print "Enter age: "
      age = gets.to_i
      print "Enter address: "
      address = gets.chomp
      residents << Resident.new(name, age, address)
      puts "✅ Resident added!"
    when 2
      puts "\n--- Resident List ---"
      if residents.empty?
        puts "No residents registered yet."
      else
        residents.each_with_index do |res, i|
          puts "#{i+1}. #{res}"
        end
      end
    when 3
      puts "Exiting... Salamat!"
      break
    else
      puts "Invalid option!"
    end
  end

