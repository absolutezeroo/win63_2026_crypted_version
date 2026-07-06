package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_2684._SafeCls_3343;
   import _SafePkg_2684._SafeCls_2827;
   import _SafePkg_1976._SafeCls_4504;
   import _SafePkg_1976._SafeCls_2549;
   import _SafePkg_1976._SafeCls_4488;
   import _SafePkg_1976._SafeCls_4503;
   import _SafePkg_2435._SafeCls_3601;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_3450;
   import com.sulake.habbo.friendbar.landingview.*;
   
   public class CommunityGoalHallOfFameWidget extends UserListWidget
   {
      
      private var _SafeStr_4556:_SafeCls_4488;
      
      private var _schedulingStr:String;
      
      public function CommunityGoalHallOfFameWidget(param1:HabboLandingView)
      {
         super(param1);
      }
      
      override public function initialize() : void
      {
         super.initialize();
         _schedulingStr = landingView.getProperty("landing.view.dynamic.slot.6.conf");
      }
      
      override protected function registerMessageListeners() : void
      {
         landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2549(onCommunityGoalHallOfFame));
         landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3601(onTimingCode));
      }
      
      override public function refresh() : void
      {
         landingView.send(new _SafeCls_2827(_schedulingStr));
      }
      
      override protected function get users() : Array
      {
         return _SafeStr_4556?.hof;
      }
      
      override protected function refreshPopup(param1:_SafeCls_4503, param2:_SafeCls_1828) : void
      {
         var _loc4_:_SafeCls_4504 = _SafeCls_4504(param1);
         param2.findChildByName("user_name_txt").caption = _loc4_.userName;
         landingView.localizationManager.registerParameter("landing.view.competition.hof.points","points","" + _loc4_.currentScore);
         param2.findChildByName("score_txt").caption = getText("landing.view.competition.hof.points");
         param2.findChildByName("rank_desc_txt").caption = getText("landing.view.competition.hof." + _SafeStr_4556.goalCode + ".rankdesc.leader");
      }
      
      override protected function getPopupXml() : String
      {
         return "competition_user_popup";
      }
      
      private function onCommunityGoalHallOfFame(param1:_SafeCls_2549) : void
      {
         _SafeStr_4556 = param1.getParser().data;
         refreshContent();
      }
      
      override protected function hasExtraLink() : Boolean
      {
         return landingView.getBoolean("landing.view.communitygoalhof.hasroomlink");
      }
      
      override protected function extraLinkClicked(param1:_SafeCls_4503) : void
      {
         landingView.send(new _SafeCls_3343(_SafeStr_4556.goalCode,param1.userId));
      }
      
      private function onTimingCode(param1:_SafeCls_3601) : void
      {
         var _loc2_:String = param1.getParser().code;
         if(param1.getParser().schedulingStr == _schedulingStr && _loc2_ != "" && !disposed)
         {
            loadConfigurationOverrides(_loc2_);
            landingView.send(new _SafeCls_3450(param1.getParser().code));
         }
      }
      
      private function loadConfigurationOverrides(param1:String) : void
      {
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         var _loc6_:String = "landing.view." + param1 + ".avatarlist.yoffsets.array";
         if(landingView.propertyExists(_loc6_))
         {
            _loc4_ = landingView.getProperty(_loc6_).split(",");
            _loc3_ = 0;
            while(_loc3_ < _loc4_.length)
            {
               _loc4_[_loc3_] = parseInt(_loc4_[_loc3_]);
               _loc3_++;
            }
            avatarOffsetsY = _loc4_;
         }
         var _loc5_:String = "landing.view." + param1 + ".avatarlist.widths.array";
         if(landingView.propertyExists(_loc5_))
         {
            _loc4_ = landingView.getProperty(_loc5_).split(",");
            _loc3_ = 0;
            while(_loc3_ < _loc4_.length)
            {
               _loc4_[_loc3_] = parseInt(_loc4_[_loc3_]);
               _loc3_++;
            }
            avatarContainerWidths = _loc4_;
         }
         var _loc2_:String = "landing.view." + param1 + ".avatarlist.startoffset";
         if(landingView.propertyExists(_loc2_))
         {
            startOffset = parseInt(landingView.getProperty(_loc2_));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2549 = "_-72d"
 * @identifier _SafeCls_2827 = "_-lP"
 * @identifier _SafeCls_3343 = "_-21L"
 * @identifier _SafeCls_3450 = "_-pt"
 * @identifier _SafeCls_3601 = "_-h1K"
 * @identifier _SafeCls_4488 = "_-TQ"
 * @identifier _SafeCls_4503 = "_-c1R"
 * @identifier _SafeCls_4504 = "_-52U"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafePkg_2435 = "_-z1Q"
 * @identifier _SafePkg_2684 = "_-12i"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
