Before do
	@Matrix  = TableOP.new
end

Given(/^a list of integer numbers$/) do |table|
	@Matrix.GetTable(table)
end

When(/^I calculate the sum of them$/) do
  @sum = @Matrix.CalculateSum()
end

Then(/^I will get (\d+)$/) do |total|
  expect(@sum).to eq(total.to_i)
end

#When(/^we ask for the full name for "(.*?)"$/) do |name|
Given('the {string} abreviation') do |cityShortName|
    @name = cityShortName
  end
  
#Then(/^we are told it is "(.*?)"$/) do |fullname|
  When('the full name  for the city is {string}') do |cityFullname|
     @fullmane = cityFullname
  end
  
  #Then(/^we are also told it had (\d+) passengers$/) do |passengers|
  Then('the population is {string}') do |population|
  	@journey = population
	  case @name
	    when "CBB"
    	  @expected = 2189198
	    when "SCZ"
		    @expected =  3203398     
      when "LPZ"
    	  @expected = 1340048          
      when "POT"
    	  @expected = 269180    
	    end
    expect(@expected).to eq(population.to_i)
   end
   
