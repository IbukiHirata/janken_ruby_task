HANDS = ["グー", "チョキ", "パー"].freeze
DIRECTIONS = ["上", "下", "左", "右"].freeze
LINE = ("-" * 15).freeze

# 0 〜 max の番号が入力されるまで聞き直す
def ask_number(max)
  loop do
    input = gets
    exit if input.nil?
    return input.to_i if input.chomp.match?(/\A[0-#{max}]\z/)
    puts "0 〜 #{max} の番号を入力してください。"
  end
end

# じゃんけんをして、勝った方（:you か :enemy）を返す
def janken
  call = "ホイ!"
  loop do
    puts "0(グー)1(チョキ)2(パー)3(戦わない)"
    my_hand = ask_number(3)
    if my_hand == 3
      puts "また遊んでね!"
      exit
    end
    puts call

    enemy_hand = rand(3)
    puts LINE
    puts "あなた:#{HANDS[my_hand]}を出しました"
    puts "相手:#{HANDS[enemy_hand]}を出しました"
    puts LINE

    # 差を 3 で割った余りで勝敗が決まる（2 なら自分の勝ち、1 なら負け、0 はあいこ）
    case (my_hand - enemy_hand) % 3
    when 2 then return :you
    when 1 then return :enemy
    end

    puts "あいこで..."
    call = "ショ!"
  end
end

# あっち向いてホイ。指と向きが一致したら true
def acchi_muite
  puts "あっち向いて〜"
  puts "0(上)1(下)2(左)3(右)"
  my_direction = ask_number(3)
  puts "ホイ!"

  enemy_direction = rand(4)
  puts LINE
  puts "あなた:#{DIRECTIONS[my_direction]}"
  puts "相手:#{DIRECTIONS[enemy_direction]}"

  my_direction == enemy_direction
end

# 向きが一致するまで、じゃんけんからくり返す
loop do
  puts "じゃんけん..."
  winner = janken
  next unless acchi_muite

  puts LINE
  puts winner == :you ? "あなたの勝ち!" : "あなたの負け..."
  break
end
