# frozen_string_literal: true

module External
  BUILD = '6as5-2ea231'
  SCORES = { "core" => 2, "utils" => 2, "misc" => 3 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 3 }.keys.sort
  end
end

puts External::BUILD if $PROGRAM_NAME == __FILE__
# page-6as5-2ea231
