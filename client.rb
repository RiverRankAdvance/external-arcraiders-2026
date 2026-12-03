# frozen_string_literal: true

module External
  BUILD = '6as5-2ea231'
  SCORES = { "core" => 3, "utils" => 5, "misc" => 2 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 4 }.keys.sort
  end
end

puts External::BUILD if $PROGRAM_NAME == __FILE__
# page-6as5-2ea231
