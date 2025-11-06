#testing myself with rewriting the question class
class Question
  attr_accessor :prompt, :answer
  def initialize(prompt, answer)
    @prompt = prompt
    @answer = answer
  end
end
p1 = "What is the capital of France?\n(a) Berlin\n(b) Madrid\n(c) Paris\n(d) Rome"
p2 = "What is 2 + 2?\n(a) 3\n(b) 4\n(c) 5\n(d) 6"
p3 = "What is the largest planet in our solar system?\n(a) Earth\n(b) Jupiter\n(c) Mars\n(d) Saturn"
#questions = { p1 => "c", p2 => "b", p3 => "b" }
questions= [Question.new(p1, "c"), Question.new(p2, "b"), Question.new(p3, "b")]
=begin def run_test(questions)
  answer = " "
  score = 0
  for question in questions
    puts question.prompt
    answer = gets.chomp
    if answer == question.answer
        puts " correct answer! "
        score += 1
      else
        puts " wrong answer! "
    end
  end
 puts  (" your score is " + score.to_s + "/" + questions.length().to_s  )
end
=end

#other way to write a loop
def run_test(questions)
  answer = ""
  score = 0
  questions.each do |question|
    puts  question.prompt
    answer = gets.chomp
    if answer == question.answer
        puts " correct answer! "
        score += 1
        else
        puts " wrong answer! "
      
    end 
    
  end
  puts  (" your score is " + score.to_s + "/" + questions.length().to_s)
end
run_test(questions)