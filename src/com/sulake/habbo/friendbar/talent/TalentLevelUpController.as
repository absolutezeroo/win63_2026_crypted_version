package com.sulake.habbo.friendbar.talent
{
   import _SafePkg_2634._SafeCls_2729;
   import _SafePkg_2740._SafeCls_4370;
   import _SafePkg_2740._SafeCls_4371;
   import _SafePkg_2740._SafeCls_4418;
   import _SafePkg_2206._SafeCls_2785;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   
   public class TalentLevelUpController implements _SafeCls_47
   {
      
      private var _habboTalent:HabboTalent;
      
      private var _disposed:Boolean;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4821:String;
      
      private var _SafeStr_6513:_SafeCls_1728;
      
      private var _SafeStr_6658:_SafeCls_1728;
      
      private var _SafeStr_6840:_SafeCls_1728;
      
      public function TalentLevelUpController(param1:HabboTalent)
      {
         super();
         _habboTalent = param1;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_6840 != null)
            {
               _SafeStr_6840.dispose();
               _SafeStr_6840 = null;
            }
            if(_SafeStr_6513 != null)
            {
               _SafeStr_6513.dispose();
               _SafeStr_6513 = null;
            }
            if(_SafeStr_6658 != null)
            {
               _SafeStr_6658.dispose();
               _SafeStr_6658 = null;
            }
            closeWindow();
            _habboTalent = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function initialize() : void
      {
         _habboTalent.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2729(onTalentLevelUp));
      }
      
      private function onTalentLevelUp(param1:_SafeCls_2729) : void
      {
         var _loc2_:_SafeCls_4418 = param1.getParser();
         if(_loc2_.level == 1 && _loc2_.talentTrackName == "helper" && _habboTalent.citizenshipEnabled)
         {
            return;
         }
         showWindow(_loc2_.talentTrackName,_loc2_.level,_loc2_.rewardPerks,_loc2_.rewardProducts);
      }
      
      public function showWindow(param1:String, param2:int, param3:Vector.<_SafeCls_4371>, param4:Vector.<_SafeCls_4370>) : void
      {
         closeWindow();
         _SafeStr_4821 = param1;
         _window = _habboTalent.getXmlWindow("level_up") as _SafeCls_1828;
         _window.center();
         _window.procedure = onWindowEvent;
         IStaticBitmapWrapperWindow(_window.findChildByName("level_decoration")).assetUri = "${image.library.url}talent/" + param1 + "_levelup_" + param2 + ".png";
         _window.findChildByName("level_up_message").caption = "${talent.track." + param1 + ".levelup.message}";
         _window.findChildByName("level_title").caption = "${talent.track." + param1 + ".level." + param2 + ".title}";
         _window.findChildByName("level_description").caption = "${talent.track." + param1 + ".level." + param2 + ".description}";
         var _loc8_:IItemListWindow = IItemListWindow(_window.findChildByName("reward_list"));
         var _loc6_:_SafeCls_1728 = _loc8_.removeListItem(_loc8_.getListItemByName("plus_template"));
         _SafeStr_6513 = _loc8_.removeListItem(_loc8_.getListItemByName("reward_product_template"));
         _SafeStr_6658 = _loc8_.removeListItem(_loc8_.getListItemByName("reward_vip_template"));
         _SafeStr_6840 = _loc8_.removeListItem(_loc8_.getListItemByName("reward_perk_template"));
         var _loc7_:Boolean = false;
         for each(var _loc5_ in param3)
         {
            if(_loc7_)
            {
               _loc8_.addListItem(_loc6_.clone());
            }
            _loc8_.addListItem(createRewardPerk(_loc5_));
            _loc7_ = true;
         }
         for each(var _loc9_ in param4)
         {
            if(_loc7_)
            {
               _loc8_.addListItem(_loc6_.clone());
            }
            _loc8_.addListItem(createRewardProduct(_loc9_));
            _loc7_ = true;
         }
         if(_loc8_.numListItems < 1)
         {
            _window.findChildByName("level_rewards").visible = false;
            IItemListWindow(_window.findChildByName("level_up_layout")).arrangeListItems();
         }
      }
      
      private function createRewardPerk(param1:_SafeCls_4371) : _SafeCls_1728
      {
         var _loc2_:_SafeCls_1828 = _SafeStr_6840.clone() as _SafeCls_1828;
         _SafeCls_2654(_SafeCls_2270(_loc2_.findChildByName("perk_image")).widget).badgeId = param1.perkId;
         _loc2_.findChildByName("perk_name").caption = "${perk." + param1.perkId + ".name}";
         return _loc2_;
      }
      
      private function createRewardProduct(param1:_SafeCls_4370) : _SafeCls_1728
      {
         var _loc2_:_SafeCls_1728 = null;
         if(param1.vipDays == 0)
         {
            _loc2_ = _SafeStr_6513.clone();
            IStaticBitmapWrapperWindow(_loc2_).assetUri = "${image.library.url}talent/reward_product_" + param1.productCode.toLowerCase().replace(" ","_") + ".png";
         }
         else
         {
            _loc2_ = _SafeStr_6658.clone();
            _SafeCls_1828(_loc2_).findChildByName("vip_length").caption = _habboTalent.localizationManager.getLocalizationWithParams("catalog.vip.item.header.days","","num_days",param1.vipDays);
         }
         return _loc2_;
      }
      
      private function closeWindow() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function onWindowEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(_window == null || Boolean(_window.disposed) || param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "header_button_close":
            case "close_button":
               closeWindow();
               break;
            case "talent_button":
               closeWindow();
               _habboTalent.tracking.trackTalentTrackOpen(_SafeStr_4821,"levelup");
               _habboTalent.send(new _SafeCls_2785(_SafeStr_4821));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_2729 = "_-L7"
 * @identifier _SafeCls_2785 = "_-y18"
 * @identifier _SafeCls_4370 = "_-b0"
 * @identifier _SafeCls_4371 = "_-i10"
 * @identifier _SafeCls_4418 = "_-wS"
 * @identifier _SafePkg_2206 = "_-y2"
 * @identifier _SafePkg_2634 = "_-AU"
 * @identifier _SafePkg_2740 = "_-q0"
 * @identifier _SafeStr_4821 = "_-R22"
 * @identifier _SafeStr_6513 = "_-Ck"
 * @identifier _SafeStr_6658 = "_-i1T"
 * @identifier _SafeStr_6840 = "_-D1a"
 */
