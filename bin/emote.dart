import 'package:televerse/televerse.dart';
import 'dart:io';

void main() async {
  final token = Platform.environment['TELEGRAM_BOT_TOKEN'];
  if (token == null) {
    print('Error: TELEGRAM_BOT_TOKEN environment variable not set.');
    return;
  }
  final bot = Bot(token);

  bot.command("start", (ctx) {
    ctx.reply("👋 Hey there! I’m your friendly emoji bot 🤖");
  });

  bot.command("emoji", (ctx) {
    final emojis = [
  "😁","😆","🤣","😂","😜","🤪","😎","🤩","🥳","😺",
  "😹","😻","🙌","👏","👍","✌️","🤟","👌","🤗","🤠",
  "💃","🕺","🎉","🎊","🎈","🎂","🍰","🧁","🍭","🍦",
  "🍨","🍧","🍩","🍪","🍫","🍬","🥤","🍹","🍸","🍷",
  "🍕","🌭","🍔","🍟","🌮","🌯","🥙","🥪","🥞","🧇",
  "🍿","🥑","🍉","🍓","🍍","🥭","🍒","🍇","🍌","🍋",
  "🌞","🌈","⭐","✨","🌟","☀️","🔥","💥","⚡","💫",
  "🎯","🏆","🥇","🥈","🥉","🎮","🎲","🧩","🎯","🎤",
  "🎧","🎷","🎺","🎸","🥁","🎻","🪕","📣","📯","🔔",
  "💌","💖","💗","💓","💞","💕","💟","💝","💜","🧡"
];
    emojis.shuffle();
    ctx.reply("Here’s your random emoji: ${emojis.first}");
  });

  await bot.start();
}
