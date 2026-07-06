package com.sulake.habbo.roomevents.wired_trading.reward_notification
{
   import _SafePkg_2640.WiredTransactionSuccessContents;
   import _SafePkg_4037.TradeRequirementNode;
   import com.sulake.core.window.components._SafeCls_2117;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRule;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.HtmlTextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.ButtonPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.HtmlPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.PaddedContainerPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts.NodeOverviewPreset;
   import com.sulake.habbo.roomevents.wired_trading.AbstractUbuntuWiredUI;
   
   public class RewardNotificationView extends AbstractUbuntuWiredUI
   {
      
      private var _SafeStr_5744:RewardNotificationController;
      
      private var _SafeStr_4697:WiredTransactionSuccessContents;
      
      private var _SafeStr_4714:TextPreset;
      
      private var _SafeStr_7478:NodeOverviewPreset;
      
      private var _SafeStr_6899:HtmlPreset;
      
      private var _SafeStr_8124:ButtonPreset;
      
      private var _SafeStr_4614:int;
      
      public function RewardNotificationView(param1:RewardNotificationController, param2:PresetManager)
      {
         super(param1.roomEvents,param2);
         _SafeStr_5744 = param1;
         _SafeStr_4714 = param2.createText("",TextParam.DEFAULT);
         _SafeStr_7478 = param2.createNodeOverviewPreset("${wiredrewards.title}",onClickNode);
         _SafeStr_6899 = param2.createHtml(localization.getLocalization("wiredrewards.earnings"),HtmlTextParam.DEFAULT);
         _SafeCls_2117(_SafeStr_6899.window).initializeLinkStyle();
         _SafeStr_8124 = param2.createButton("${wiredrewards.ok}",onClickButton);
         var _loc4_:SimpleListViewPreset = param2.createSimpleListView(true,[_SafeStr_4714,_SafeStr_7478,_SafeStr_6899,_SafeStr_8124]);
         var _loc3_:PaddedContainerPreset = param2.createPaddedContainerPreset(_loc4_,7,7,7,7);
         framePreset = param2.createFramePreset([_loc3_],onCloseClicked);
         framePreset.resizeToWidth(276);
         framePreset.title = "${wiredrewards.title}";
      }
      
      private static function hasCreditNode(param1:TradeRequirementRule) : Boolean
      {
         for each(var _loc2_ in param1.nodes)
         {
            if(_loc2_.type == TradeRequirementNode.TYPE_COIN)
            {
               return true;
            }
         }
         return false;
      }
      
      private function onClickNode(param1:TradeRequirementNode) : void
      {
         _SafeStr_5744.context.createLinkEvent(param1.type == TradeRequirementNode.TYPE_COIN ? "habboUI/open/vault" : "inventory/open");
      }
      
      private function onClickButton() : void
      {
         onCloseClicked();
      }
      
      override protected function hideFrame() : void
      {
         super.hideFrame();
         _SafeStr_5744.closeRewardView(this);
      }
      
      override protected function get isBoundToParentRect() : Boolean
      {
         return true;
      }
      
      public function show(param1:WiredTransactionSuccessContents, param2:int, param3:int, param4:int) : void
      {
         _SafeStr_4697 = param1;
         _SafeStr_4714.text = param1.rewardText.length == 0 ? "${wiredrewards.desc_default}" : param1.rewardText;
         _SafeStr_7478.rule = param1.rewardContents;
         var _loc5_:Boolean = hasCreditNode(param1.rewardContents);
         _SafeStr_6899.visible = _loc5_;
         showFrame();
         window.x += param2;
         window.y += param3;
         _SafeStr_4614 = param4;
      }
      
      public function get viewIndex() : int
      {
         return _SafeStr_4614;
      }
      
      public function get contents() : WiredTransactionSuccessContents
      {
         return _SafeStr_4697;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(isShowing())
         {
            hide();
         }
         _SafeStr_8124 = null;
         _SafeStr_7478 = null;
         _SafeStr_4714 = null;
         _SafeStr_6899 = null;
         _SafeStr_5744 = null;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2117 = "_-O9"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafePkg_4037 = "_-o1t"
 * @identifier _SafeStr_4614 = "_-V1u"
 * @identifier _SafeStr_4697 = "_-P1x"
 * @identifier _SafeStr_4714 = "_-32F"
 * @identifier _SafeStr_5744 = "_-po"
 * @identifier _SafeStr_6899 = "_-BJ"
 * @identifier _SafeStr_7478 = "_-F1x"
 * @identifier _SafeStr_8124 = "_-q19"
 */
