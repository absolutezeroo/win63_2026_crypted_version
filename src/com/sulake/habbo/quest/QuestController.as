package com.sulake.habbo.quest
{
   import _SafePkg_1976._SafeCls_1975;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.quest.seasonalcalendar.MainWindow;
   
   public class QuestController implements _SafeCls_47, _SafeCls_64
   {
      
      private var _questEngine:HabboQuestEngine;
      
      private var _SafeStr_5508:QuestsList;
      
      private var _questDetails:QuestDetails;
      
      private var _SafeStr_5871:QuestCompleted;
      
      private var _SafeStr_5813:NextQuestTimer;
      
      private var _SafeStr_5435:MainWindow;
      
      private var _questTrackers:_SafeCls_481;
      
      public function QuestController(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
         _questTrackers = new _SafeCls_481();
         _SafeStr_5508 = new QuestsList(_questEngine);
         _questDetails = new QuestDetails(_questEngine);
         _SafeStr_5871 = new QuestCompleted(_questEngine);
         _SafeStr_5813 = new NextQuestTimer(_questEngine);
         _SafeStr_5435 = new MainWindow(_questEngine);
      }
      
      public function onToolbarClick() : void
      {
         if(_questEngine.isSeasonalCalendarEnabled())
         {
            _SafeStr_5435.onToolbarClick();
            _SafeStr_5508.close();
         }
         else
         {
            _SafeStr_5508.onToolbarClick();
         }
      }
      
      private function getOrCreateTracker(param1:String, param2:Boolean = true) : QuestTracker
      {
         var _loc3_:QuestTracker = _questTrackers.getValue(param1);
         if(_loc3_ == null && param2)
         {
            _loc3_ = new QuestTracker(_questEngine);
            _questTrackers.add(param1,_loc3_);
         }
         return _loc3_;
      }
      
      public function getTracker(param1:String) : QuestTracker
      {
         return getOrCreateTracker(param1,false);
      }
      
      private function cleanTrackers(param1:Boolean) : void
      {
         var _loc3_:QuestTracker = null;
         var _loc4_:Array = [];
         for each(var _loc2_ in _questTrackers.getKeys())
         {
            _loc3_ = _questTrackers.getValue(_loc2_);
            if(_loc3_.canBeDisposed || param1)
            {
               _loc3_.dispose();
               _loc4_.push(_loc2_);
            }
         }
         for each(_loc2_ in _loc4_)
         {
            _questTrackers.remove(_loc2_);
         }
      }
      
      public function onQuest(param1:_SafeCls_1975) : void
      {
         var _loc2_:QuestTracker = getOrCreateTracker(param1.campaignChainCode);
         _loc2_.onQuest(param1);
         if(_loc2_.campaignChainCode == null)
         {
            _questTrackers.remove(param1.campaignChainCode);
         }
         _questDetails.onQuest(param1);
         _SafeStr_5871.onQuest(param1);
         _SafeStr_5813.onQuest(param1);
      }
      
      public function onQuestCompleted(param1:_SafeCls_1975, param2:Boolean) : void
      {
         var _loc3_:QuestTracker = getOrCreateTracker(param1.campaignChainCode);
         _loc3_.onQuestCompleted(param1,param2);
         _questDetails.onQuestCompleted(param1);
         _SafeStr_5871.onQuestCompleted(param1,param2);
      }
      
      public function onQuestCancelled(param1:String) : void
      {
         var _loc2_:QuestTracker = getOrCreateTracker(param1,false);
         if(_loc2_ != null)
         {
            _loc2_.onQuestCancelled();
         }
         _questDetails.onQuestCancelled(param1);
         _SafeStr_5871.onQuestCancelled();
         _SafeStr_5813.onQuestCancelled();
      }
      
      public function onRoomEnter() : void
      {
         var _loc1_:String = getDefaultCampaign();
         if(_loc1_ == null || _loc1_ == "")
         {
            return;
         }
         getOrCreateTracker(_loc1_).startDefaultCampaign(_loc1_);
      }
      
      public function onRoomExit() : void
      {
         _SafeStr_5508.onRoomExit();
         _SafeStr_5435.onRoomExit();
         for each(var _loc1_ in _questTrackers.getValues())
         {
            _loc1_.onRoomExit();
         }
         _questDetails.onRoomExit();
         _SafeStr_5813.onRoomExit();
      }
      
      public function update(param1:uint) : void
      {
         _SafeStr_5871.update(param1);
         for each(var _loc2_ in _questTrackers.getValues())
         {
            _loc2_.update(param1);
         }
         _SafeStr_5813.update(param1);
         _SafeStr_5508.update(param1);
         _questDetails.update(param1);
         _SafeStr_5435.update(param1);
         cleanTrackers(false);
      }
      
      public function dispose() : void
      {
         _questEngine = null;
         if(_SafeStr_5508)
         {
            _SafeStr_5508.dispose();
            _SafeStr_5508 = null;
         }
         if(_questTrackers)
         {
            cleanTrackers(true);
            _questTrackers.dispose();
            _questTrackers = null;
         }
         if(_questDetails)
         {
            _questDetails.dispose();
            _questDetails = null;
         }
         if(_SafeStr_5871)
         {
            _SafeStr_5871.dispose();
            _SafeStr_5871 = null;
         }
         if(_SafeStr_5813)
         {
            _SafeStr_5813.dispose();
            _SafeStr_5813 = null;
         }
         if(_SafeStr_5435)
         {
            _SafeStr_5435.dispose();
            _SafeStr_5435 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function get questsList() : QuestsList
      {
         return _SafeStr_5508;
      }
      
      public function get questDetails() : QuestDetails
      {
         return _questDetails;
      }
      
      public function get seasonalCalendarWindow() : MainWindow
      {
         return _SafeStr_5435;
      }
      
      public function onActivityPoints(param1:int, param2:int) : void
      {
         if(_SafeStr_5435)
         {
            _SafeStr_5435.onActivityPoints(param1,param2);
         }
      }
      
      public function getDefaultCampaign() : String
      {
         var _loc1_:String = _questEngine.getProperty("questing.defaultCampaign");
         return _loc1_ == null ? "" : _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1975 = "_-U1x"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_5435 = "_-a20"
 * @identifier _SafeStr_5508 = "_-8X"
 * @identifier _SafeStr_5813 = "_-X14"
 * @identifier _SafeStr_5871 = "_-F2x"
 */
