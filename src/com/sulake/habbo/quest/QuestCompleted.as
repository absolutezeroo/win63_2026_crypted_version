package com.sulake.habbo.quest
{
   import _SafePkg_1976._SafeCls_1975;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_3460;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_1837;
   
   public class QuestCompleted implements _SafeCls_47
   {
      
      private static const _SafeStr_11113:int = 2000;
      
      private static const TEXT_HEIGHT_SPACING:int = 5;
      
      private static const MIN_DESC_HEIGHT:int = 31;
      
      private var _window:_SafeCls_2110;
      
      private var _questEngine:HabboQuestEngine;
      
      private var _SafeStr_4677:_SafeCls_1975;
      
      private var _SafeStr_5822:Animation;
      
      private var _SafeStr_6540:int;
      
      public function QuestCompleted(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
      }
      
      public function dispose() : void
      {
         _questEngine = null;
         _SafeStr_4677 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_5822)
         {
            _SafeStr_5822.dispose();
            _SafeStr_5822 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _window == null;
      }
      
      public function onQuest(param1:_SafeCls_1975) : void
      {
         close();
      }
      
      public function onQuestCancelled() : void
      {
         close();
      }
      
      public function onQuestCompleted(param1:_SafeCls_1975, param2:Boolean) : void
      {
         if(param2)
         {
            prepare(param1);
            _SafeStr_6540 = 2000;
         }
      }
      
      private function close() : void
      {
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      private function onNextQuest(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _window.visible = false;
         _questEngine.questController.questDetails.openForNextQuest = _questEngine.getBoolean("questing.showDetailsForNextQuest");
         _questEngine.send(new _SafeCls_3460());
      }
      
      private function onMoreQuests(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _window.visible = false;
            _questEngine.questController.questsList.setOpenOnQuestsEvent();
            _questEngine.send(new _SafeCls_1837());
         }
      }
      
      public function prepare(param1:_SafeCls_1975) : void
      {
         _SafeStr_4677 = param1;
         if(_window == null)
         {
            _window = _SafeCls_2110(_questEngine.getXmlWindow("QuestCompletedDialog"));
            _window.findChildByTag("close").procedure = onNextQuest;
            _window.findChildByName("next_quest_button").procedure = onNextQuest;
            _window.findChildByName("more_quests_button").procedure = onMoreQuests;
            _window.findChildByName("catalog_link_region").procedure = onCatalogLink;
            _SafeStr_5822 = _questEngine.getTwinkleAnimation(_window);
         }
         _window.findChildByName("catalog_link_txt").caption = _questEngine.localization.getLocalizationWithParams("quests.completed.cataloglink","","currencyname",_questEngine.catalog.getActivityPointName(_SafeStr_4677.activityPointType));
         _questEngine.localization.registerParameter("quests.completed.reward","amount",_SafeStr_4677.rewardCurrencyAmount.toString());
         _questEngine.localization.registerParameter("quests.completed.reward","currencyname",_questEngine.catalog.getActivityPointName(_SafeStr_4677.activityPointType));
         _window.findChildByName("reward_txt").caption = _questEngine.localization.getLocalization("quests.completed.reward","quests.completed.reward");
         _window.findChildByName("reward_txt").visible = _SafeStr_4677.activityPointType >= 0 && _SafeStr_4677.rewardCurrencyAmount > 0;
         _window.visible = false;
         _window.findChildByName("congrats_txt").caption = _questEngine.localization.getLocalization(_SafeStr_4677.lastQuestInCampaign ? "quests.completed.campaign.caption" : "quests.completed.quest.caption");
         _window.findChildByName("more_quests_button").visible = _SafeStr_4677.lastQuestInCampaign;
         _window.findChildByName("campaign_reward_icon").visible = _SafeStr_4677.lastQuestInCampaign;
         _window.findChildByName("catalog_link_region").visible = !_SafeStr_4677.lastQuestInCampaign && _SafeStr_4677.rewardCurrencyAmount > 0;
         _window.findChildByName("next_quest_button").visible = !_SafeStr_4677.lastQuestInCampaign;
         _window.findChildByName("reward_icon").visible = !_SafeStr_4677.lastQuestInCampaign;
         _window.findChildByName("campaign_reward_icon").visible = _SafeStr_4677.lastQuestInCampaign;
         _window.findChildByName("campaign_pic_bitmap").visible = _SafeStr_4677.lastQuestInCampaign;
         setWindowTitle(_SafeStr_4677.lastQuestInCampaign ? "quests.completed.campaign.title" : "quests.completed.quest.title");
         _questEngine.setupCampaignImage(_window,param1,_SafeStr_4677.lastQuestInCampaign);
         var _loc5_:ITextWindow = ITextWindow(_window.findChildByName("desc_txt"));
         var _loc3_:int = int(_loc5_.height);
         setDesc(_SafeStr_4677.getQuestLocalizationKey() + ".completed");
         _loc5_.height = Math.max(31,_loc5_.textHeight + 5);
         var _loc4_:int = _loc5_.height - _loc3_;
         _window.height += _loc4_;
      }
      
      private function setWindowTitle(param1:String) : void
      {
         _questEngine.localization.registerParameter(param1,"category",_questEngine.getCampaignName(_SafeStr_4677));
         _window.caption = _questEngine.localization.getLocalization(param1,param1);
      }
      
      private function setDesc(param1:String) : void
      {
         _window.findChildByName("desc_txt").caption = _questEngine.localization.getLocalization(param1,param1);
      }
      
      private function onCatalogLink(param1:_SafeCls_1884, param2:_SafeCls_1728 = null) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _questEngine.openCatalog(_SafeStr_4677);
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_6540 > 0)
         {
            _SafeStr_6540 -= param1;
            if(_SafeStr_6540 < 1)
            {
               _window.center();
               _window.visible = true;
               _window.activate();
               if(_SafeStr_4677.lastQuestInCampaign)
               {
                  _SafeStr_5822.restart();
               }
               else
               {
                  _SafeStr_5822.stop();
               }
            }
         }
         if(_SafeStr_5822 != null)
         {
            _SafeStr_5822.update(param1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1837 = "_-Ka"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1975 = "_-U1x"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_3460 = "_-B1Q"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4677 = "_-a1t"
 * @identifier _SafeStr_5822 = "_-J1d"
 * @identifier _SafeStr_6540 = "_-R2w"
 * @identifier _SafeStr_11113 = "_-F2k"
 */
