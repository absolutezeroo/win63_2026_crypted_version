package
{
   import com.sulake.bootstrap.HabboQuestEngineBootstrap;
   import com.sulake.iid.IIDHabboQuestEngine;
   import mx.core.SimpleApplication;
   
   [SecureSWF(rename="false")]
   public class HabboQuestEngineCom extends SimpleApplication
   {
      
      public static var manifest:Class = _SafeCls_1139;
      
      public static var requiredClasses:Array = new Array(HabboQuestEngineBootstrap,IIDHabboQuestEngine);
      
      public static const icon_quest_hidden:Class = _SafeCls_972;
      
      public static const Campaign:Class = _SafeCls_107;
      
      public static const CampaignCompleted:Class = _SafeCls_106;
      
      public static const EntryArrows:Class = EntryArrows_xml$57e56f9ab734c7a82e3821624d1ab0592036746626;
      
      public static const QuestEntry:Class = QuestEntry_xml$3e56d44165c08d45faa35012d7ab2d15600108190;
      
      public static const Quest:Class = Quest_xml$e655d113073d5c2dcc9c06d48dd22aa11331686852;
      
      public static const QuestDetails:Class = _SafeCls_121;
      
      public static const Quests:Class = Quests_xml$87175126bd8d367918201c4e94fb8336963221565;
      
      public static const QuestTracker:Class = QuestTracker_xml$23ea1823ff08d4a3da588807223be5aa621466064;
      
      public static const QuestCompletedDialog:Class = QuestCompletedDialog_xml$167c9ddb2bbb984e4846daa49310ecfd225617565;
      
      public static const QuestHelp:Class = _SafeCls_122;
      
      public static const AchievementCategory:Class = _SafeCls_99;
      
      public static const Achievements:Class = _SafeCls_103;
      
      public static const AchievementsResolutions:Class = _SafeCls_102;
      
      public static const AchievementResolutionProgress:Class = AchievementResolutionProgress_xml$b709375b36ac314db7c611381e2e6557145921406;
      
      public static const AchievementResolutionCompleted:Class = AchievementResolutionCompleted_xml$3cd78428c6c7de24e428321c50da06b61362205758;
      
      public static const Achievement:Class = _SafeCls_101;
      
      public static const AchievementSimple:Class = _SafeCls_100;
      
      public static const ProgressBar:Class = ProgressBar_xml$14eafe47ea2844ef1e4142b55beb0649809715352;
      
      public static const NextQuestTimer:Class = NextQuestTimer_xml$42d94e9bc46f8c8db274a656b523fe2d618159536;
      
      public static const SeasonalCalendar:Class = _SafeCls_123;
      
      public static const RoomCompetition:Class = RoomCompetition_xml$2f49592e07a987279453a45306c44a951302597850;
      
      public static const calendar_quest_complete:Class = _SafeCls_294;
      
      public static const arrow_back_active:Class = _SafeCls_208;
      
      public static const arrow_back_inactive:Class = _SafeCls_210;
      
      public static const arrow_back_hilite:Class = _SafeCls_209;
      
      public static const arrow_next_active:Class = arrow_next_active_png$d678693933b362e7740a907e847e1af32003046770;
      
      public static const arrow_next_inactive:Class = _SafeCls_215;
      
      public static const arrow_next_hilite:Class = arrow_next_hilite_png$f7a84524e5e5c1e130dabbfb21c46be71380841387;
      
      public static const stripe_mask_L:Class = _SafeCls_1540;
      
      public static const stripe_mask_R:Class = _SafeCls_1541;
      
      public static var icon_hourglass_png:Class = _SafeCls_950;
      
      public static const daily_tasks_xml:Class = _SafeCls_472;
      
      public static const dailytasks_unclaimed_xml:Class = dailytasks_unclaimed_xml$31082e329a6873123fd8b22a099124401451409255;
      
      public static const reward_track_main_xml:Class = main_xml$6817a80e0bd8ae27cf8781f42a58211e668458837;
      
      public static const reward_track_premium_purchase_confirmation_xml:Class = _SafeCls_1319;
      
      public function HabboQuestEngineCom()
      {
         super();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_99 = "AchievementCategory_xml$4d5dd43f3d99d93e8bd4526544c57821-1680682575"
 * @identifier _SafeCls_100 = "AchievementSimple_xml$bf1e9b06e6b382e24e7aa0d9924f0749-1801882587"
 * @identifier _SafeCls_101 = "Achievement_xml$aa4b63b21e30560045e10f0f17049411-1370811753"
 * @identifier _SafeCls_102 = "AchievementsResolutions_xml$119cf7031c74c3a866dcd562b62c20fa-512269573"
 * @identifier _SafeCls_103 = "Achievements_xml$085befc5a988168f82ab7720be6b69c6-168440574"
 * @identifier _SafeCls_106 = "CampaignCompleted_xml$791851e83b7173981bdbdbce1eedb485-586927741"
 * @identifier _SafeCls_107 = "Campaign_xml$7e08a9a7956fc8364874792cee99c8cb-1354629122"
 * @identifier _SafeCls_121 = "QuestDetails_xml$03b0226a4a0f586b4318959ac6afa1f1-1064609810"
 * @identifier _SafeCls_122 = "QuestHelp_xml$7a4743b7b79fd50360318e5dfd972734-535677509"
 * @identifier _SafeCls_123 = "SeasonalCalendar_xml$39d9938578630c1638c2c1f05a98a4af-155742054"
 * @identifier _SafeCls_208 = "arrow_back_active_png$4f7ad452739eca3429dc9111041d7859-358245498"
 * @identifier _SafeCls_209 = "arrow_back_hilite_png$37b8f5a29394c7ae81f34ea8c031586f-980717505"
 * @identifier _SafeCls_210 = "arrow_back_inactive_png$52a08b2607f8738d3502d6947859c57e-1224857821"
 * @identifier _SafeCls_215 = "arrow_next_inactive_png$d7e4b1a8c7e85996f4847b1e9dde42b2-658011729"
 * @identifier _SafeCls_294 = "calendar_quest_complete_png$045f78b98d85c228de397130a24b45e8-477462603"
 * @identifier _SafeCls_472 = "dailytasks_xml$7279eebd343d8821f13d4fd1797d9b8c-240190142"
 * @identifier _SafeCls_950 = "icon_hourglass_png$4bcbac77d43843594c33047d4077803f-696574747"
 * @identifier _SafeCls_972 = "icon_quest_hidden_png$fe9357b49e40e9410338d80b9408bb13-1489475072"
 * @identifier _SafeCls_1139 = "manifest_xml$c6a80097ef19c17fc91fd160b8b4925b-1940658338"
 * @identifier _SafeCls_1319 = "premium_purchase_confirmation_xml$f66224aaa01cd9af961fc7c6659f74a0-289457933"
 * @identifier _SafeCls_1540 = "stripe_mask_L_png$9c1d2d1dbbc32bd2ca244d90956abccd-733415487"
 * @identifier _SafeCls_1541 = "stripe_mask_R_png$0b732556d4196fdec741d03619a240ab-739936033"
 */
