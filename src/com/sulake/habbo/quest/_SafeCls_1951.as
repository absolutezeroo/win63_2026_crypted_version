package com.sulake.habbo.quest
{
   import _SafePkg_2010._SafeCls_2325;
   import _SafePkg_2010._SafeCls_2009;
   import _SafePkg_2010._SafeCls_2011;
   import _SafePkg_1731._SafeCls_2180;
   import _SafePkg_1929._SafeCls_1928;
   import _SafePkg_3259._SafeCls_3814;
   import _SafePkg_3259._SafeCls_3558;
   import _SafePkg_3259._SafeCls_3258;
   import _SafePkg_2411._SafeCls_2786;
   import _SafePkg_2411._SafeCls_3627;
   import _SafePkg_2411._SafeCls_2687;
   import _SafePkg_1820._SafeCls_3803;
   import _SafePkg_1976._SafeCls_2832;
   import _SafePkg_1976._SafeCls_2664;
   import _SafePkg_1976._SafeCls_3681;
   import _SafePkg_1976._SafeCls_3591;
   import _SafePkg_1976._SafeCls_3714;
   import _SafePkg_3055._SafeCls_3983;
   import _SafePkg_3055._SafeCls_3054;
   import _SafePkg_3055._SafeCls_3262;
   import _SafePkg_1710._SafeCls_2385;
   import _SafePkg_2176._SafeCls_2175;
   import _SafePkg_1810._SafeCls_1809;
   import _SafePkg_2102._SafeCls_3810;
   import _SafePkg_2102._SafeCls_2527;
   import _SafePkg_2102._SafeCls_3092;
   import _SafePkg_2102._SafeCls_2134;
   import _SafePkg_1708._SafeCls_2870;
   import _SafePkg_2638._SafeCls_2979;
   import _SafePkg_2638._SafeCls_2637;
   import _SafePkg_2638._SafeCls_3023;
   import _SafePkg_2435._SafeCls_2434;
   import _SafePkg_2435._SafeCls_2536;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.catalog.purse._SafeCls_1938;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_3526;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_3628;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_3479;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_3084;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_3984;
   import com.sulake.habbo.quest.events.QuestCompletedEvent;
   import com.sulake.habbo.quest.events.QuestsListEvent;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1951 implements _SafeCls_47
   {
      
      private var _questEngine:HabboQuestEngine;
      
      private var _SafeStr_8636:_SafeCls_1785;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function _SafeCls_1951(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
         var _loc2_:_SafeCls_73 = _questEngine.communication;
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3810(onFurnisChanged));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2832(onQuest));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2011(onActivityPointsNotification));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2385(onRoomSettingsSaved));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2664(onSeasonalQuests));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3814(onAchievementResolutionProgress));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3092(onFurnisChanged));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2536(onCompetitionEntrySubmitResult));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2434(onCompetitionVotingInfo));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2786(onAchievement));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2687(onAchievements));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3627(onAchievementsScore));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3714(onQuestCompleted));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2180(onSubscriptionUserInfoEvent));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2870(onIsFirstLoginOfDay));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3681(onQuestCancelled));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2325(onActivityPoints));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2009(onLevelUp));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3558(onAchievementResolutionCompleted));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3258(onAchievementResolutions));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2527(onFurnisChanged));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1928(onRoomExit));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2134(onRoomEnter));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3591(onQuests));
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      private function onQuestCompleted(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3084 = (param1 as _SafeCls_3714).getParser();
         _SafeCls_51.log("Quest Completed: " + _loc2_.questData.campaignCode + " quest: " + _loc2_.questData.id);
         _questEngine.questController.onQuestCompleted(_loc2_.questData,_loc2_.showDialog);
         if(_questEngine.isSeasonalQuest(_loc2_.questData))
         {
            _questEngine.events.dispatchEvent(new QuestCompletedEvent("qce_seasonal",_loc2_.questData));
         }
      }
      
      private function onQuestCancelled(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3479 = _SafeCls_3681(param1).getParser();
         _SafeCls_51.log("Quest Cancelled: " + _loc2_.quest.id);
         _questEngine.questController.onQuestCancelled(_loc2_.quest.campaignChainCode);
         if(_loc2_.expired)
         {
            _questEngine.windowManager.alert("${quests.expired.title}","${quests.expired.body}",0,null);
         }
      }
      
      private function onQuests(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3526 = (param1 as _SafeCls_3591).getParser();
         _SafeCls_51.log("Got Quests: " + _loc2_.quests + ", " + _loc2_.openWindow);
         _questEngine.events.dispatchEvent(new QuestsListEvent("qu_quests",_loc2_.quests,_loc2_.openWindow));
      }
      
      private function onSeasonalQuests(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3628 = (param1 as _SafeCls_2664).getParser();
         _SafeCls_51.log("Got seasonal Quests: " + _loc2_.quests);
         _questEngine.events.dispatchEvent(new QuestsListEvent("qe_quests_seasonal",_loc2_.quests,true));
      }
      
      private function onQuest(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3984 = (param1 as _SafeCls_2832).getParser();
         _SafeCls_51.log("Got Quest: " + _loc2_.quest);
         _questEngine.questController.onQuest(_loc2_.quest);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_8636)
         {
            _SafeStr_8636.dispose();
            _SafeStr_8636 = null;
         }
         _SafeStr_5769 = true;
      }
      
      private function onRoomEnter(param1:_SafeCls_2134) : void
      {
         _questEngine.roomCompetitionController.onRoomEnter(param1);
         _questEngine.currentlyInRoom = true;
      }
      
      private function onRoomExit(param1:IMessageEvent) : void
      {
         _questEngine.questController.onRoomExit();
         _questEngine.achievementController.onRoomExit();
         _questEngine.roomCompetitionController.onRoomExit();
         _questEngine.currentlyInRoom = false;
      }
      
      private function onFurnisChanged(param1:IMessageEvent) : void
      {
         _questEngine.roomCompetitionController.onContextChanged();
      }
      
      private function onRoomSettingsSaved(param1:IMessageEvent) : void
      {
         _questEngine.roomCompetitionController.onContextChanged();
      }
      
      private function onAchievements(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2687 = param1 as _SafeCls_2687;
         var _loc3_:_SafeCls_2979 = _loc2_.getParser() as _SafeCls_2979;
         _questEngine.achievementController.onAchievements(_loc3_.achievements,_loc3_.defaultCategory);
      }
      
      private function onAchievementResolutions(param1:_SafeCls_3258) : void
      {
         var _loc2_:_SafeCls_3983 = param1.getParser();
         _questEngine.achievementsResolutionController.onResolutionAchievements(_loc2_.stuffId,_loc2_.achievements,_loc2_.endTime);
      }
      
      private function onAchievementResolutionProgress(param1:_SafeCls_3814) : void
      {
         var _loc2_:_SafeCls_3262 = param1.getParser();
         _questEngine.achievementsResolutionController.onResolutionProgress(_loc2_.stuffId,_loc2_.achievementId,_loc2_.requiredLevelBadgeCode,_loc2_.userProgress,_loc2_.totalProgress,_loc2_.endTime);
      }
      
      private function onAchievementResolutionCompleted(param1:_SafeCls_3558) : void
      {
         var _loc2_:_SafeCls_3054 = param1.getParser();
         _questEngine.achievementsResolutionController.onResolutionCompleted(_loc2_.badgeCode,_loc2_.stuffCode);
      }
      
      private function onAchievement(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2786 = param1 as _SafeCls_2786;
         var _loc3_:_SafeCls_3023 = _loc2_.getParser() as _SafeCls_3023;
         _questEngine.achievementController.onAchievement(_loc3_.achievement);
         _questEngine.achievementsResolutionController.onAchievement(_loc3_.achievement);
      }
      
      private function onAchievementsScore(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3627 = param1 as _SafeCls_3627;
         var _loc3_:_SafeCls_2637 = _loc2_.getParser() as _SafeCls_2637;
         _questEngine.localization.registerParameter("achievements.categories.score","score",_loc3_.score.toString());
      }
      
      private function onLevelUp(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2009 = param1 as _SafeCls_2009;
         var _loc3_:_SafeCls_1809 = _loc2_.getParser();
         var _loc4_:String = _questEngine.localization.getBadgeBaseName(_loc3_.data.badgeCode);
         _questEngine.send(new _SafeCls_2175("Achievements",_loc4_,"Leveled","",_loc3_.data.level));
         _questEngine.achievementsResolutionController.onLevelUp(_loc3_.data);
      }
      
      private function onIsFirstLoginOfDay(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3803 = (param1 as _SafeCls_2870).getParser();
         _questEngine.setIsFirstLoginOfDay(_loc2_.isFirstLoginOfDay);
      }
      
      private function onCompetitionEntrySubmitResult(param1:_SafeCls_2536) : void
      {
         _questEngine.roomCompetitionController.onCompetitionEntrySubmitResult(param1);
      }
      
      private function onCompetitionVotingInfo(param1:_SafeCls_2434) : void
      {
         _questEngine.roomCompetitionController.onCompetitionVotingInfo(param1);
      }
      
      private function onSubscriptionUserInfoEvent(param1:_SafeCls_2180) : void
      {
         if(param1.getParser().isVIP && param1.getParser().responseType == 2)
         {
            _questEngine.roomCompetitionController.sendRoomCompetitionInit();
         }
      }
      
      private function onActivityPoints(param1:IMessageEvent) : void
      {
         var _loc3_:Dictionary = _SafeCls_2325(param1).points;
         for each(var _loc4_ in _SafeCls_1938.values())
         {
            _questEngine.questController.onActivityPoints(_loc4_,0);
         }
         for(var _loc2_ in _loc3_)
         {
            _questEngine.questController.onActivityPoints(int(_loc2_),_loc3_[_loc2_]);
         }
      }
      
      private function onActivityPointsNotification(param1:_SafeCls_2011) : void
      {
         _questEngine.questController.onActivityPoints(param1.type,param1.amount);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1809 = "_-yB"
 * @identifier _SafeCls_1928 = "_-z1u"
 * @identifier _SafeCls_1938 = "_-O17"
 * @identifier _SafeCls_1951 = "_-Q2O"
 * @identifier _SafeCls_2009 = "_-F2Z"
 * @identifier _SafeCls_2011 = "_-eI"
 * @identifier _SafeCls_2134 = "_-zp"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2180 = "_-ww"
 * @identifier _SafeCls_2325 = "_-02Q"
 * @identifier _SafeCls_2385 = "_-C2L"
 * @identifier _SafeCls_2434 = "_-H1w"
 * @identifier _SafeCls_2527 = "_-R16"
 * @identifier _SafeCls_2536 = "_-Ou"
 * @identifier _SafeCls_2637 = "_-QU"
 * @identifier _SafeCls_2664 = "_-FV"
 * @identifier _SafeCls_2687 = "_-t1c"
 * @identifier _SafeCls_2786 = "_-NP"
 * @identifier _SafeCls_2832 = "_-82Q"
 * @identifier _SafeCls_2870 = "_-fj"
 * @identifier _SafeCls_2979 = "_-L2I"
 * @identifier _SafeCls_3023 = "_-p1z"
 * @identifier _SafeCls_3054 = "_-92R"
 * @identifier _SafeCls_3084 = "_-YZ"
 * @identifier _SafeCls_3092 = "_-Uv"
 * @identifier _SafeCls_3258 = "_-K2V"
 * @identifier _SafeCls_3262 = "_-w1t"
 * @identifier _SafeCls_3479 = "_-O1u"
 * @identifier _SafeCls_3526 = "_-C2o"
 * @identifier _SafeCls_3558 = "_-Gi"
 * @identifier _SafeCls_3591 = "_-Z1g"
 * @identifier _SafeCls_3627 = "_-kN"
 * @identifier _SafeCls_3628 = "_-J2G"
 * @identifier _SafeCls_3681 = "_-WQ"
 * @identifier _SafeCls_3714 = "_-a13"
 * @identifier _SafeCls_3803 = "_-mm"
 * @identifier _SafeCls_3810 = "_-P2B"
 * @identifier _SafeCls_3814 = "_-26"
 * @identifier _SafeCls_3983 = "_-8L"
 * @identifier _SafeCls_3984 = "_-bz"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafePkg_1929 = "_-623"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafePkg_2411 = "_-82W"
 * @identifier _SafePkg_2435 = "_-z1Q"
 * @identifier _SafePkg_2638 = "_-qk"
 * @identifier _SafePkg_3055 = "_-G1W"
 * @identifier _SafePkg_3259 = "_-72q"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_8636 = "_-62s"
 */
