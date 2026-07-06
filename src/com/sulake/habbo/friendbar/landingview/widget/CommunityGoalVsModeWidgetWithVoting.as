package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_3950._SafeCls_3949;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   
   public class CommunityGoalVsModeWidgetWithVoting extends CommunityGoalVsModeWidget
   {
      
      private var _SafeStr_7169:_SafeCls_1728;
      
      private var _SafeStr_7191:_SafeCls_1728;
      
      private var _SafeStr_10269:String;
      
      public function CommunityGoalVsModeWidgetWithVoting(param1:HabboLandingView)
      {
         super(param1,true);
      }
      
      override public function initialize() : void
      {
         super.initialize();
         _SafeStr_7169 = _SafeStr_4681.findChildByName("community_vote_one_button");
         _SafeStr_7169.procedure = onVoteOptionOneClick;
         _SafeStr_7191 = _SafeStr_4681.findChildByName("community_vote_two_button");
         _SafeStr_7191.procedure = onVoteOptionTwoClick;
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3949(onInfo));
      }
      
      override public function refresh() : void
      {
         super.refresh();
         if(communityProgress != null)
         {
            if(_SafeStr_7169 != null)
            {
               _SafeStr_7169.visible = communityProgress.personalContributionScore == 0;
            }
            if(_SafeStr_7191 != null)
            {
               _SafeStr_7191.visible = communityProgress.personalContributionScore == 0;
            }
         }
      }
      
      private function onVoteOptionOneClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            hideVoteButtons();
            _landingView.communityGoalVote(1);
            _landingView.tracking.trackGoogle("landingView","click_voteoption_one");
         }
      }
      
      private function onVoteOptionTwoClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            hideVoteButtons();
            _landingView.communityGoalVote(2);
            _landingView.tracking.trackGoogle("landingView","click_voteoption_two");
         }
      }
      
      private function onInfo(param1:_SafeCls_3949) : void
      {
         if(param1.getParser().acknowledged)
         {
            hideVoteButtons();
         }
      }
      
      private function hideVoteButtons() : void
      {
         _SafeStr_7169.visible = false;
         _SafeStr_7191.visible = false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_3949 = "_-e16"
 * @identifier _SafePkg_3950 = "_-P12"
 * @identifier _SafeStr_4681 = "_-72y"
 * @identifier _SafeStr_7169 = "_-c1E"
 * @identifier _SafeStr_7191 = "_-x1A"
 * @identifier _SafeStr_10269 = "_-b1b"
 */
