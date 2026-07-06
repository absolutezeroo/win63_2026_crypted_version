package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_1976._SafeCls_3866;
   import _SafePkg_1976._SafeCls_4497;
   import _SafePkg_2102._SafeCls_2316;
   import _SafePkg_1708._SafeCls_1924;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.habbo.friendbar.landingview.*;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISettingsAwareWidget;
   import com.sulake.habbo.friendbar.landingview.layout.CommonWidgetSettings;
   import com.sulake.habbo.friendbar.landingview.layout.WidgetContainerLayout;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   
   public class CommunityGoalPrizesWidget implements ILandingViewWidget, ISettingsAwareWidget
   {
      
      private var _landingView:HabboLandingView;
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_4556:_SafeCls_4497;
      
      private var _SafeStr_5551:String;
      
      public function CommunityGoalPrizesWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
      }
      
      public function get container() : _SafeCls_1728
      {
         return _container;
      }
      
      public function dispose() : void
      {
         _landingView = null;
         _container = null;
         _SafeStr_4556 = null;
      }
      
      public function initialize() : void
      {
         _container = _SafeCls_1828(_landingView.getXmlWindow("achievement_competition_prizes"));
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3866(onCommunityGoalProgress));
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2316(onUserChange));
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_1924(onUserObject));
      }
      
      public function refresh() : void
      {
         refreshContent();
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      private function refreshContent() : void
      {
         if(_SafeStr_4556 == null)
         {
            _container.visible = false;
            return;
         }
         _container.visible = true;
         setPrizeRankLimits(1);
         setPrizeRankLimits(2);
         setPrizeRankLimits(3);
         _landingView.localizationManager.registerParameter(getCompetitionSpecificKey("yourrankinfo"),"points","" + _SafeStr_4556.personalContributionScore);
         _container.findChildByName("caption_txt").caption = getCompetitionSpecificText("caption");
         _container.findChildByName("info_txt").caption = getCompetitionSpecificText("info");
         _container.findChildByName("reward_name_txt").caption = getCompetitionSpecificText("rewardname");
         _container.findChildByName("reward_info_txt").caption = getCompetitionSpecificText("rewardinfo");
         _container.findChildByName("rank_1_txt").caption = getCompetitionSpecificText("rank1");
         _container.findChildByName("rank_2_txt").caption = getCompetitionSpecificText("rank2");
         _container.findChildByName("rank_3_txt").caption = getCompetitionSpecificText("rank3");
         _container.findChildByName("user_rank_border").visible = !_SafeStr_4556.hasGoalExpired || _SafeStr_4556.personalContributionRank > 0;
         var _loc1_:String = _SafeStr_4556.hasGoalExpired ? "yourfinalrank" : (_SafeStr_4556.personalContributionRank > 0 ? "yourrank" : "youarenotranked");
         _landingView.localizationManager.registerParameter(getKey(_loc1_),"rank","" + _SafeStr_4556.personalContributionRank);
         _container.findChildByName("user_rank_txt").caption = getText(_loc1_);
         _container.findChildByName("user_rank_info_txt").visible = !_SafeStr_4556.hasGoalExpired;
         _container.findChildByName("user_rank_info_txt").caption = getCompetitionSpecificText(_SafeStr_4556.personalContributionRank > 0 ? "yourrankinfo" : "youarenotrankedinfo");
         IStaticBitmapWrapperWindow(_container.findChildByName("reward_image")).assetUri = "${image.library.url}reception/" + _SafeStr_4556.goalCode + "Reward.png";
      }
      
      private function setPrizeRankLimits(param1:int) : void
      {
         var _loc4_:int = 0;
         _loc4_ = 0;
         var _loc5_:int = 1;
         _loc4_ = 0;
         while(_loc4_ < param1)
         {
            _loc5_ += resolveStartRank(param1 - _loc4_);
            _loc4_++;
         }
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < param1)
         {
            _loc3_ += resolveEndRank(param1 - _loc4_);
            _loc4_++;
         }
         var _loc6_:String = _loc5_ == _loc3_ ? getKey("rank") : getKey("ranks");
         var _loc2_:String = _landingView.localizationManager.getLocalizationWithParams(_loc6_,"","start",_loc5_,"end",_loc3_);
         _container.findChildByName("rank_" + param1 + "_info_txt").caption = _loc2_;
      }
      
      private function resolveStartRank(param1:int) : int
      {
         return _SafeStr_4556.rewardUserLimits[param1 - 2];
      }
      
      private function resolveEndRank(param1:int) : int
      {
         return _SafeStr_4556.rewardUserLimits[param1 - 1];
      }
      
      private function onCommunityGoalProgress(param1:_SafeCls_3866) : void
      {
         _SafeStr_4556 = param1.getParser().data;
         refreshContent();
      }
      
      private function getKey(param1:String) : String
      {
         return "landing.view.competition.prizes." + param1;
      }
      
      private function getCompetitionSpecificKey(param1:String) : String
      {
         var _loc2_:String = getKey(_SafeStr_4556.goalCode + "." + param1);
         _SafeCls_51.log("foobar: " + _loc2_);
         return _loc2_;
      }
      
      private function getCompetitionSpecificText(param1:String) : String
      {
         var _loc2_:String = getCompetitionSpecificKey(param1);
         return "${" + _loc2_ + "}";
      }
      
      private function getText(param1:String) : String
      {
         var _loc2_:String = getKey(param1);
         return "${" + _loc2_ + "}";
      }
      
      private function onUserObject(param1:_SafeCls_1924) : void
      {
         _SafeStr_5551 = param1.getParser().figure;
         refreshAvatarInfo();
      }
      
      private function onUserChange(param1:_SafeCls_2316) : void
      {
         if(param1 != null && param1.id == -1)
         {
            _SafeStr_5551 = param1.figure;
            refreshAvatarInfo();
         }
      }
      
      private function refreshAvatarInfo() : void
      {
         var _loc1_:_SafeCls_2270 = _SafeCls_2270(_container.findChildByName("avatar_image"));
         var _loc2_:_SafeCls_2592 = _SafeCls_2592(_loc1_.widget);
         _loc2_.figure = _SafeStr_5551;
      }
      
      public function set settings(param1:CommonWidgetSettings) : void
      {
         WidgetContainerLayout.applyCommonWidgetSettings(_container,param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1924 = "_-B13"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2316 = "_-92"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_3866 = "_-U2X"
 * @identifier _SafeCls_4497 = "_-x1O"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_5551 = "_-F2b"
 */
