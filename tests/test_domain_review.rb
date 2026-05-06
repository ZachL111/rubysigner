require 'minitest/autorun'
require 'domain_review'

class DomainReviewTest < Minitest::Test
  def test_domain_lane
    item = Rubysigner::DomainReview.new(signal: 51, slack: 29, drag: 8, confidence: 89)
    assert_equal 196, Rubysigner.domain_review_score(item)
    assert_equal "ship", Rubysigner.domain_review_lane(item)
  end
end
