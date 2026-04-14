require 'sinatra'
require 'rack/session'
require_relative 'lib/board'
require_relative 'lib/player'

use Rack::Session::Cookie,
    secret: 'tictactoe_secret_key_must_be_at_least_64_bytes_long_for_rack_session_2x!!',
    same_site: :strict

get '/' do
  erb :index
end

post '/new' do
  name1 = params[:name1].to_s.strip
  name2 = params[:name2].to_s.strip
  name1 = 'Player 1' if name1.empty?
  name2 = 'Player 2' if name2.empty?

  session[:cells]          = Board.new.to_a
  session[:current_marker] = 'X'
  session[:names]          = { 'X' => name1, 'O' => name2 }
  session[:status]         = 'playing'

  redirect '/'
end

post '/move' do
  redirect '/' unless session[:status] == 'playing'

  board  = Board.from_a(session[:cells])
  marker = session[:current_marker]

  if board.place_marker(params[:position], marker)
    session[:cells] = board.to_a

    if board.winner?(marker)
      session[:status] = "#{marker}_wins"
    elsif board.full?
      session[:status] = 'draw'
    else
      session[:current_marker] = marker == 'X' ? 'O' : 'X'
    end
  end

  redirect '/'
end

post '/reset' do
  session.clear
  redirect '/'
end
