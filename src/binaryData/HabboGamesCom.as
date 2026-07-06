package
{
   import com.sulake.bootstrap.HabboGameManagerBootstrap;
   import com.sulake.iid.IIDHabboGameManager;
   import mx.core.SimpleApplication;
   
   [SecureSWF(rename="false")]
   public class HabboGamesCom extends SimpleApplication
   {
      
      private static var _logEnabled:Boolean = true;
      
      public static var manifest:Class = manifest_xml$076b59e102d7c785b028b90d677037421207337433;
      
      public static const explosion0001:Class = _SafeCls_567;
      
      public static const explosion0002:Class = _SafeCls_568;
      
      public static const explosion0003:Class = _SafeCls_569;
      
      public static const explosion0004:Class = _SafeCls_570;
      
      public static const explosion0005:Class = _SafeCls_571;
      
      public static const explosion0006:Class = _SafeCls_572;
      
      public static const explosion0007:Class = _SafeCls_573;
      
      public static const explosion0008:Class = _SafeCls_574;
      
      public static const explosion0009:Class = _SafeCls_575;
      
      public static const explosion0010:Class = _SafeCls_576;
      
      public static const explosion0011:Class = _SafeCls_577;
      
      public static const explosion0012:Class = _SafeCls_578;
      
      public static const hc_icon:Class = hc_icon_png$aefc0b7d5f02b3117aeff01554d3df771822544874;
      
      public static const btn_more_games_10:Class = btn_more_games_10_png$d71ea1d7131e8862212cd78d461dedcb739807873;
      
      public static const btn_more_games_10_hi:Class = btn_more_games_10_hi_png$c6a78f4e5c0cccfef9a99273cfc2bacc807769157;
      
      public static const btn_more_games_100:Class = btn_more_games_100_png$ce3d6e5a82f8e36d1920bd927300533d1538271829;
      
      public static const btn_more_games_100_hi:Class = _SafeCls_276;
      
      public static const btn_more_games_300:Class = btn_more_games_300_png$2ad572fd285225a10c3d01f4f5ef19c0843359703;
      
      public static const btn_more_games_300_hi:Class = btn_more_games_300_hi_png$5cc1c90ae3ab910f7944e8027c4cb89e589622839;
      
      public static const bg_sky:Class = _SafeCls_253;
      
      public static const bg_sunshine:Class = _SafeCls_254;
      
      public static const bg_vista_1:Class = bg_vista_1_png$c1910a819f9fd909cf6ebca7aae6b49d861833502;
      
      public static const bg_vista_2:Class = bg_vista_2_png$73a7b538eeab9d2889f812848d906dc6849404319;
      
      public static const bg_vista_3:Class = bg_vista_3_png$92f98288ff8c40cc8c91a9b13c243a01850589720;
      
      public static const blue_ball:Class = blue_ball_png$0e5a8cff4f2b6242553f0013fcf2d46a74746209;
      
      public static const blue_ball_rematch:Class = _SafeCls_257;
      
      public static const blue_glove:Class = blue_glove_png$e93a1efe2d5ab2b77d3e29bc5d9243d41922350413;
      
      public static const blue_infobox:Class = _SafeCls_258;
      
      public static const blue_square:Class = _SafeCls_259;
      
      public static const gray_ball:Class = _SafeCls_747;
      
      public static const gray_infobox:Class = gray_infobox_png$1eebc89b580170bf21bfbeedd0fb0ec81604237826;
      
      public static const gray_square:Class = _SafeCls_748;
      
      public static const green_square:Class = _SafeCls_750;
      
      public static const load_1:Class = load_1_png$526e6f217ab58ea3661abda53ce52894381537193;
      
      public static const load_2:Class = load_2_png$6c75f359272f21bce0304aa1fea44277378282538;
      
      public static const load_3:Class = load_3_png$ec4c9dcfaeed7ec4df873f5ed13b3e9f379468459;
      
      public static const load_4:Class = load_4_png$220f1df685651c5b38ce77b087574b59383784228;
      
      public static const load_5:Class = load_5_png$457b8251eabe4990b25e1204662861b2384986533;
      
      public static const load_6:Class = load_6_png$5fa0f5d4f33709599be76e0593fe5f80381961254;
      
      public static const load_7:Class = load_7_png$61579ea2bbec474a0d3154632c8722ba383147175;
      
      public static const load_8:Class = load_8_png$a1db5f7b50df3e68579ed2e1901125da383301408;
      
      public static const red_ball:Class = red_ball_png$891114ffe60508b24c8220b6cc848361763047670;
      
      public static const red_ball_rematch:Class = red_ball_rematch_png$5ae6c415b4b2a13fa80c52bed6705d43900499233;
      
      public static const red_glove:Class = red_glove_png$54eb142ffc3fe550cb23247cf477556f1221947992;
      
      public static const red_infobox:Class = _SafeCls_1360;
      
      public static const red_square:Class = red_square_png$e6eef5e754c6a3ea5e7a72e3e5a6431d1050466964;
      
      public static const snowstorm_logo:Class = snowstorm_logo_png$519707ef11d5b16e314cb4a83d589e8d1173727645;
      
      public static const ui_ball_indicator_bg:Class = _SafeCls_1614;
      
      public static const ui_ball:Class = ui_ball_png$18bb9d90783d89009d0117b9d42494051770545407;
      
      public static const ui_exit_down:Class = _SafeCls_1615;
      
      public static const ui_exit_up:Class = ui_exit_up_png$74a929bcd8657159f221971e3d7160ad817506738;
      
      public static const ui_make_balls_down:Class = ui_make_balls_down_png$a1b7194fd620d6cd267f1c2267ad77661581471244;
      
      public static const ui_make_balls_up:Class = _SafeCls_1617;
      
      public static const ui_me_bg:Class = _SafeCls_1618;
      
      public static const rematch_1:Class = rematch_1_png$72117910914b6055c8a965c70fed3ddd1066505537;
      
      public static const rematch_2:Class = rematch_2_png$fdd205f5d7f91acd6c23f7e6e4d8b9c31071902146;
      
      public static const rematch_3:Class = rematch_3_png$94e8e6ade5bbb310a172aabfc0e6ee831073071171;
      
      public static const rematch_4:Class = rematch_4_png$e8fccf8342bd94f6c99234502a4eb8591070062812;
      
      public static const rematch_5:Class = rematch_5_png$5112ee4c8ba9b8a83e261bc7f0d534781071003485;
      
      public static const rematch_6:Class = rematch_6_png$7dd7cf19633b801aa40b047f45724a9f1071124446;
      
      public static const ui_me_health_0:Class = _SafeCls_1619;
      
      public static const ui_me_health_1:Class = _SafeCls_1620;
      
      public static const ui_me_health_2:Class = _SafeCls_1621;
      
      public static const ui_me_health_3:Class = _SafeCls_1622;
      
      public static const ui_me_health_4:Class = _SafeCls_1623;
      
      public static const ui_me_health_5:Class = _SafeCls_1624;
      
      public static const ui_me_minus_1:Class = _SafeCls_1625;
      
      public static const ui_me_minus_2:Class = _SafeCls_1626;
      
      public static const ui_me_minus_3:Class = _SafeCls_1627;
      
      public static const ui_me_minus_4:Class = _SafeCls_1628;
      
      public static const ui_me_plus_1:Class = _SafeCls_1629;
      
      public static const ui_me_plus_2:Class = _SafeCls_1630;
      
      public static const ui_me_plus_3:Class = _SafeCls_1631;
      
      public static const ui_me_plus_4:Class = _SafeCls_1632;
      
      public static const ui_no_balls_1:Class = _SafeCls_1633;
      
      public static const ui_no_balls_2:Class = _SafeCls_1634;
      
      public static const ui_no_balls_3:Class = _SafeCls_1635;
      
      public static const ui_no_balls_4:Class = _SafeCls_1636;
      
      public static const ui_timer_and_points:Class = ui_timer_and_points_png$512e87df65c94e31e6993849216ede79826292213;
      
      public static const arena_8_preview:Class = arena_8_preview_png$c3a608a5d63e940a8e9d6d9f1f8a78551801871806;
      
      public static const arena_9_preview:Class = arena_9_preview_png$7889a15b11a70c81abcbcf54095822a61558539071;
      
      public static const arena_10_preview:Class = arena_10_preview_png$b3667e0be053b4f3719e3ab0f3504e56308118369;
      
      public static const arena_11_preview:Class = arena_11_preview_png$edfa114262f93b9b257ed98b53aca04364522978;
      
      public static const arena_12_preview:Class = arena_12_preview_png$a36630274009117a6e0b1e00f33652ea1957139555;
      
      public static const star_empty:Class = star_empty_png$5e65d3db99e2285af8e30ecc2d538f771461071009;
      
      public static const star_filled_bronze:Class = star_filled_bronze_png$51e67f4d6df09daf5d8773607b7a985c1686542587;
      
      public static const star_filled_silver:Class = star_filled_silver_png$d691e5ccb064856360353c495dc416d9900676838;
      
      public static const star_filled_gold:Class = _SafeCls_1530;
      
      public static const quick_play_background:Class = _SafeCls_1348;
      
      public static const quick_play_instructions:Class = quick_play_instructions_png$5f499c5fb3cbe48395e7724334d676381947389099;
      
      public static const quick_play_teaser:Class = _SafeCls_1349;
      
      public static const free_games_bg:Class = free_games_bg_png$843af12c324cff802f611279d03814931846374675;
      
      public static const leaderboard_bg:Class = leaderboard_bg_png$74875342e932f036056de41019109d281071316952;
      
      public static const leaderboard_divider:Class = _SafeCls_1101;
      
      public static const leaderboard_highlighter:Class = _SafeCls_1102;
      
      public static const left_black:Class = _SafeCls_1103;
      
      public static const left_blue:Class = left_blue_png$4d97c0c9129848f2e2e67fef80289db1494678455;
      
      public static const right_black:Class = _SafeCls_1380;
      
      public static const right_blue:Class = _SafeCls_1381;
      
      public static const add_friend_icon_blue:Class = add_friend_icon_blue_png$6406c86cb71b473958e1d092562547bd1488892646;
      
      public static const add_friend_icon_red:Class = add_friend_icon_red_png$1cd9a27310844094d9dc83234e8413aa1467527643;
      
      public static const add_friend_icon_green:Class = _SafeCls_199;
      
      public static const scroll_down_normal:Class = _SafeCls_1414;
      
      public static const scroll_down_click:Class = _SafeCls_1412;
      
      public static const scroll_down_hilite:Class = scroll_down_hilite_png$92895155d858e83129ad89e6dc55e49f815356299;
      
      public static const scroll_down_inactive:Class = _SafeCls_1413;
      
      public static const scroll_up_normal:Class = _SafeCls_1416;
      
      public static const scroll_up_click:Class = scroll_up_click_png$9e2d69fe2b9a493ba2f0d6a09910c5c71222056883;
      
      public static const scroll_up_hilite:Class = scroll_up_hilite_png$5ff348f5d5370e3b826cc31c6840ef4d956551522;
      
      public static const scroll_up_inactive:Class = _SafeCls_1415;
      
      public static const scroll_left:Class = scroll_left_png$b761f0f8aa5092235dd59ffd77a707201187154926;
      
      public static const scroll_right:Class = scroll_right_png$b280597aa05cf01e5aeee4d57075c710803138363;
      
      public static const throw_1_1:Class = throw_1_1_png$e58a869e50ed6a8d10d5ec46fa12d47e718454856;
      
      public static const throw_1_2:Class = throw_1_2_png$f16e81f418f141e65c66191af979be73707057865;
      
      public static const throw_1_3:Class = throw_1_3_png$bb06e05c870f829f5539ad0abd10cd14708260682;
      
      public static const throw_1_4:Class = throw_1_4_png$aa212ea37cfa253eb529a50f5a3d5c77708381643;
      
      public static const throw_2_1:Class = _SafeCls_1570;
      
      public static const throw_2_2:Class = _SafeCls_1571;
      
      public static const throw_2_3:Class = _SafeCls_1572;
      
      public static const throw_2_4:Class = _SafeCls_1573;
      
      public static const throw_2_5:Class = _SafeCls_1574;
      
      public static const throw_3_1:Class = _SafeCls_1575;
      
      public static const throw_3_2:Class = _SafeCls_1576;
      
      public static const throw_3_3:Class = _SafeCls_1577;
      
      public static const throw_3_4:Class = _SafeCls_1578;
      
      public static const throw_3_5:Class = _SafeCls_1579;
      
      public static const balls_1:Class = _SafeCls_246;
      
      public static const balls_2:Class = _SafeCls_247;
      
      public static const balls_3:Class = _SafeCls_248;
      
      public static const balls_4:Class = _SafeCls_249;
      
      public static const balls_5:Class = _SafeCls_250;
      
      public static const move_1:Class = move_1_png$4fe957559eab81518d6489b18ced6723865693971;
      
      public static const move_2:Class = move_2_png$0f0070a5de3a2d4a5fe7158e82b63f2c871057836;
      
      public static const move_3:Class = move_3_png$aadb10c2b04a722bca338cdcb8871166872259629;
      
      public static const move_4:Class = move_4_png$4d8f825e59e18c3b876728a226adfcf0869251246;
      
      public static const pagination_ball:Class = _SafeCls_1285;
      
      public static const pagination_ball_hilite:Class = pagination_ball_hilite_png$658df89ad7b6a1741eae481a72227102661014442;
      
      public static const games_main:Class = games_main_xml$ef28836dc182cabc2e454da886691420579798996;
      
      public static const instructions_list_item:Class = instructions_list_item_xml$bee63734c92c511eada69a8c5e2c4c72694466153;
      
      public static const counter:Class = _SafeCls_450;
      
      public static const figure:Class = _SafeCls_589;
      
      public static const snowwar_ending:Class = _SafeCls_1501;
      
      public static const snowwar_exit:Class = snowwar_exit_xml$c24e9967a6bc3eb83f8bce82ed54c9d71863983676;
      
      public static const snowwar_lobby_player:Class = snowwar_lobby_player_xml$bef0edb909f10dcbbedd4845d157785a1102902152;
      
      public static const snowwar_lobby_player_team_1:Class = _SafeCls_1506;
      
      public static const snowwar_lobby_player_team_2:Class = _SafeCls_1507;
      
      public static const snowwar_results_player_team_1:Class = snowwar_results_player_team_1_xml$766aa422609b66c298e7c33f62132b3a1220365206;
      
      public static const snowwar_results_player_team_2:Class = snowwar_results_player_team_2_xml$9e8e281e33af869e91bd05dbd60be1691330553365;
      
      public static const snowwar_own_stats:Class = snowwar_own_stats_xml$213fbe24435b3e553ef0000ae5504727293169108;
      
      public static const snowwar_snowballs:Class = _SafeCls_1508;
      
      public static const snowwar_team_scores:Class = snowwar_team_scores_xml$01f1dce5ae9d46e047f670b8a25af50a811839223;
      
      public static const snowwar_timer:Class = _SafeCls_1509;
      
      public static var snowwar_loading_background_xml:Class = _SafeCls_1505;
      
      public static var snowwar_exit_confirmation:Class = _SafeCls_1502;
      
      public static var snowwar_leaderboard:Class = _SafeCls_1504;
      
      public static var snowwar_leaderboard_entry:Class = _SafeCls_1503;
      
      public static var requiredClasses:Array = new Array(HabboGameManagerBootstrap,IIDHabboGameManager);
      
      public function HabboGamesCom()
      {
         super();
      }
      
      public static function set logEnabled(param1:Boolean) : void
      {
         _logEnabled = param1;
      }
      
      public static function get logEnabled() : Boolean
      {
         return false;
      }
      
      public static function log(... rest) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_199 = "add_friend_icon_green_png$d704861672f8be9de42671e2d20ceed4-1707246843"
 * @identifier _SafeCls_246 = "balls_1_png$c5a3d615c68e2e2a1f42eea71f653453-1989042100"
 * @identifier _SafeCls_247 = "balls_2_png$842a7a08a08bf28236232cb50f526078-1992050483"
 * @identifier _SafeCls_248 = "balls_3_png$bea8e88c551174f0e1620cba37ee1924-1990880434"
 * @identifier _SafeCls_249 = "balls_4_png$332a6ed6458b9cc0e2db5f0af094cd48-2002261041"
 * @identifier _SafeCls_250 = "balls_5_png$feb602f4b59dc51323ab7eeaed76f792-2002140600"
 * @identifier _SafeCls_253 = "bg_sky_png$91ed3567d36a36d260ab5fc9ad49a262-1042036168"
 * @identifier _SafeCls_254 = "bg_sunshine_png$4e0624b0c8b8e96a811e9a864d0db2b2-1332579698"
 * @identifier _SafeCls_257 = "blue_ball_rematch_png$e28fc4f29dc50b9c61cd6e4a0af0fcdf-1837039444"
 * @identifier _SafeCls_258 = "blue_infobox_png$5ea3ebb51c7bbb0e5b19ce6c2ac34199-537645431"
 * @identifier _SafeCls_259 = "blue_square_png$c628f923ec8d3604d6dcead0a267daa9-1128090169"
 * @identifier _SafeCls_276 = "btn_more_games_100_hi_png$eb7ef5d569d2ab6b4c0d07dea5d91640-867581839"
 * @identifier _SafeCls_450 = "counter_xml$f143bb6e426ef98fa949eb3b52d87c71-51089180"
 * @identifier _SafeCls_567 = "explosion0001_png$ea28cb2f068edf15662c9963330d5030-2141814153"
 * @identifier _SafeCls_568 = "explosion0002_png$8714206959bc6665ebf90f42532aaaba-2141676816"
 * @identifier _SafeCls_569 = "explosion0003_png$26a85a354a7c2198af82d069d04949b4-1616185999"
 * @identifier _SafeCls_570 = "explosion0004_png$f9187d7703d7a4ea4d73f15c9c68b23c-1615016462"
 * @identifier _SafeCls_571 = "explosion0005_png$81417ab3626aab7a01effc129c1d4e40-1618008973"
 * @identifier _SafeCls_572 = "explosion0006_png$058dddcc6b5584261f5ed96ff743ac4a-1617871732"
 * @identifier _SafeCls_573 = "explosion0007_png$e07895bc98d501d15df33eaafe8f3ff1-1612507379"
 * @identifier _SafeCls_574 = "explosion0008_png$c202678e5719836f48d75cda8fa09966-1611305074"
 * @identifier _SafeCls_575 = "explosion0009_png$4fe1ed29984b3f7ec67a196b1bd40eb4-1614330353"
 * @identifier _SafeCls_576 = "explosion0010_png$49601c642843ffe1e89513c10ae683e7-1640938731"
 * @identifier _SafeCls_577 = "explosion0011_png$d97a12778caaa45255d207536fb35612-1643947114"
 * @identifier _SafeCls_578 = "explosion0012_png$465e52da753adb67f514722940d75072-1642745321"
 * @identifier _SafeCls_589 = "figure_xml$1b75923adbedf580531be59de4707e21-2054708984"
 * @identifier _SafeCls_747 = "gray_ball_png$9a4f9e57d9146d5e31a36f7341dda929-640898808"
 * @identifier _SafeCls_748 = "gray_square_png$a81057673412a5eb8df4f512d3decbf2-1205669970"
 * @identifier _SafeCls_750 = "green_square_png$7860b5f10c5e8f0b6d804952c72fb11b-1251563286"
 * @identifier _SafeCls_1101 = "leaderboard_divider_png$dbdd38f74a3ae9c5224af436cd1c533f-2071319412"
 * @identifier _SafeCls_1102 = "leaderboard_highlighter_png$5f5301cc3ff3e3db4cc4a9803c3d581b-44097724"
 * @identifier _SafeCls_1103 = "left_black_png$d0ced800a31df38fbd022485422c33b5-1444544168"
 * @identifier _SafeCls_1285 = "pagination_ball_png$26f09f94378dbe54355af9d9845637a0-914671566"
 * @identifier _SafeCls_1348 = "quick_play_background_png$eddfa1cb1181736ad578f947e9566aeb-1764416004"
 * @identifier _SafeCls_1349 = "quick_play_teaser_png$8a0ce280b155059758030bef1338d657-1093489634"
 * @identifier _SafeCls_1360 = "red_infobox_png$fc25b8138df2d2c61f151c4f1b94dd01-2098270636"
 * @identifier _SafeCls_1380 = "right_black_png$a37fe17f1aaf7e8386ed01ea5a99b5bd-404279479"
 * @identifier _SafeCls_1381 = "right_blue_png$c57fb714c9b429548f6d3de1f6676d1d-729115226"
 * @identifier _SafeCls_1412 = "scroll_down_click_png$24b0afa9788ce2f7b1c5686ea8c47387-1718749174"
 * @identifier _SafeCls_1413 = "scroll_down_inactive_png$d1b28a42567519a785313722931166c8-1121500273"
 * @identifier _SafeCls_1414 = "scroll_down_normal_png$9eef8adde5fc2eea5b82bfb638cd89df-1697682381"
 * @identifier _SafeCls_1415 = "scroll_up_inactive_png$157024ab2a8fdf4c9158295d593492a1-443713242"
 * @identifier _SafeCls_1416 = "scroll_up_normal_png$85b10ebacf9e053f0686d71a4b90b609-2090211926"
 * @identifier _SafeCls_1501 = "snowwar_ending_xml$ab89c2374963b9f6d53425de06b89274-249520437"
 * @identifier _SafeCls_1502 = "snowwar_exit_confirmation_xml$2ead5c571124972a775d0218d9bdbed6-323185948"
 * @identifier _SafeCls_1503 = "snowwar_leaderboard_entry_xml$6c3a8f2735069e9ba577cfbab81125ab-1798346654"
 * @identifier _SafeCls_1504 = "snowwar_leaderboard_xml$cb987ff977fe81a5f111fa6eecd90703-1499050947"
 * @identifier _SafeCls_1505 = "snowwar_loading_background_xml$978581fee4e7ca838742c313b5e8e932-1286807391"
 * @identifier _SafeCls_1506 = "snowwar_lobby_player_team_1_xml$408b6ec89ba77c2a6efe412f09301eac-1291028874"
 * @identifier _SafeCls_1507 = "snowwar_lobby_player_team_2_xml$8e29d4abd29be8d291f1c513b843c82a-1289851147"
 * @identifier _SafeCls_1508 = "snowwar_snowballs_xml$bb343b3cf0fe8d260dfff89a1f88f625-1350028959"
 * @identifier _SafeCls_1509 = "snowwar_timer_xml$9d7f4e691ba0b01dccd4bc2f057c6570-167439115"
 * @identifier _SafeCls_1530 = "star_filled_gold_png$887f861c95d2d9624b134462232706fb-2123222863"
 * @identifier _SafeCls_1570 = "throw_2_1_png$df72500a43c8955c5b51fe2a7ebdf896-704837879"
 * @identifier _SafeCls_1571 = "throw_2_2_png$d406211a057b1a8ae1dcb4b06c6008c3-707846262"
 * @identifier _SafeCls_1572 = "throw_2_3_png$479322f66d878579e7e3e95c91ba7dc8-707693045"
 * @identifier _SafeCls_1573 = "throw_2_4_png$c79dabf9b8dae853095505aa1fe2740f-719106428"
 * @identifier _SafeCls_1574 = "throw_2_5_png$316f8305556b5de1c0136d15387e5f72-717924091"
 * @identifier _SafeCls_1575 = "throw_3_1_png$0dcf2eb2bc584047df0fb3bfa35d7e9f-2132313142"
 * @identifier _SafeCls_1576 = "throw_3_2_png$2cc1f464a9c4a465848e1560345e0196-2132192693"
 * @identifier _SafeCls_1577 = "throw_3_3_png$c6440071dfc168750d7fba86cd98899c-2130990396"
 * @identifier _SafeCls_1578 = "throw_3_4_png$3b8f41db31360c758b912c918bc1d326-2134014651"
 * @identifier _SafeCls_1579 = "throw_3_5_png$d7446bb71c68de5d6f158c95046ce7fd-2132828730"
 * @identifier _SafeCls_1614 = "ui_ball_indicator_bg_png$8fbe9ec26e7af0f62db9d4b6c095c4a8-1826078373"
 * @identifier _SafeCls_1615 = "ui_exit_down_png$ac609fa912c6e655ecb5e5f6f6bd7c4c-965572919"
 * @identifier _SafeCls_1617 = "ui_make_balls_up_png$83e58a0848a46d573fbabc7ee0b6f799-89525195"
 * @identifier _SafeCls_1618 = "ui_me_bg_png$141c8d236fe1e6cf65c8bb02a806591f-1342840094"
 * @identifier _SafeCls_1619 = "ui_me_health_0_png$9cfb12cdd1058f4cfdaafef45be14847-865974598"
 * @identifier _SafeCls_1620 = "ui_me_health_1_png$7b00eff9c5b1177acf6b8357e3869ffa-864792261"
 * @identifier _SafeCls_1621 = "ui_me_health_2_png$d1bef8183ef75b14d68784c10e46f177-867784268"
 * @identifier _SafeCls_1622 = "ui_me_health_3_png$c08e8c8109f1796a7a34c25b849086f9-867663819"
 * @identifier _SafeCls_1623 = "ui_me_health_4_png$ebd6b676fd3399bf0b6f7c8f20435d29-866477898"
 * @identifier _SafeCls_1624 = "ui_me_health_5_png$37322b62006ee7ba76912820661c0148-877857993"
 * @identifier _SafeCls_1625 = "ui_me_minus_1_png$80767b4172ad1a373eb1e941b0eef6e5-875990749"
 * @identifier _SafeCls_1626 = "ui_me_minus_2_png$5369cdacf00e20cb85bbf2711ce2501e-874821188"
 * @identifier _SafeCls_1627 = "ui_me_minus_3_png$a60ad8ab988f13407747f5b5c78a12e6-886202307"
 * @identifier _SafeCls_1628 = "ui_me_minus_4_png$bba5b528db5339fe82edf4a5d86d6a0a-885016386"
 * @identifier _SafeCls_1629 = "ui_me_plus_1_png$c3c381493588dd6e6ccf4e2a38440372-1845930247"
 * @identifier _SafeCls_1630 = "ui_me_plus_2_png$6a28161d01143f52259eaeccaf666ae8-1848925830"
 * @identifier _SafeCls_1631 = "ui_me_plus_3_png$a76e80c911f712f91843f6fa152f614f-1847739909"
 * @identifier _SafeCls_1632 = "ui_me_plus_4_png$c8d349746ccf3cc282a58c163b3cdd39-1859153804"
 * @identifier _SafeCls_1633 = "ui_no_balls_1_png$0182058d3d5828c228dce76848eb47c4-1870749776"
 * @identifier _SafeCls_1634 = "ui_no_balls_2_png$709339b868e9a21a36f9eb6cdb88ba80-1874790863"
 * @identifier _SafeCls_1635 = "ui_no_balls_3_png$37e6ac4b5270b6fdc784aeec04b8f20a-1873621326"
 * @identifier _SafeCls_1636 = "ui_no_balls_4_png$c41db7c8a08dd9342b9ff921c052e54a-1348150989"
 */
