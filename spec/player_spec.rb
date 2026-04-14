require 'spec_helper'

RSpec.describe Player do
  subject(:player) { described_class.new('Alice', 'X') }

  describe '#initialize' do
    it 'sets the name correctly' do
      expect(player.name).to eq('Alice')
    end

    it 'sets the marker correctly' do
      expect(player.marker).to eq('X')
    end
  end

  describe '#get_move' do
    it 'returns the input after chomp' do
      allow($stdin).to receive(:gets).and_return("5\n")
      expect(player.get_move).to eq('5')
    end
  end
end
