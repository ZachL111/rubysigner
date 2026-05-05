require 'minitest/autorun'
require 'policy'

class PolicyTest < Minitest::Test
  def test_fixture_decisions
    signal_case_1 = Rubysigner::Signal.new(demand: 83, capacity: 82, latency: 18, risk: 9, weight: 4)
    assert_equal 192, Rubysigner.score(signal_case_1)
    assert_equal 'accept', Rubysigner.classify(signal_case_1)
    signal_case_2 = Rubysigner::Signal.new(demand: 61, capacity: 82, latency: 13, risk: 21, weight: 13)
    assert_equal 146, Rubysigner.score(signal_case_2)
    assert_equal 'review', Rubysigner.classify(signal_case_2)
    signal_case_3 = Rubysigner::Signal.new(demand: 99, capacity: 72, latency: 18, risk: 17, weight: 13)
    assert_equal 218, Rubysigner.score(signal_case_3)
    assert_equal 'accept', Rubysigner.classify(signal_case_3)
  end
end
