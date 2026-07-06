package com.sulake.habbo.roomevents.wired_trading.chests.settings
{
   import _SafePkg_2417._SafeCls_2819;
   import _SafePkg_2478._SafeCls_2477;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.ListScrollParams;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.BorderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.UsageInfoSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import com.sulake.habbo.roomevents.wired_trading.AbstractUbuntuWiredUI;
   import com.sulake.habbo.roomevents.wired_trading.chests.WiredChestController;
   import com.sulake.habbo.roomevents.wired_trading.chests._SafeCls_4300;
   import flash.system.Capabilities;
   
   public class ChestNotificationSettingsUI extends AbstractUbuntuWiredUI
   {
      
      private var _chestController:WiredChestController;
      
      private var _SafeStr_5883:CheckboxGroupPreset;
      
      private var _SafeStr_7002:SectionPreset;
      
      private var _SafeStr_5480:CheckboxGroupPreset;
      
      private var _notificationMode:DropdownPreset;
      
      private var _SafeStr_7346:_SafeCls_2477;
      
      private var _chestType:int;
      
      private var _chestId:int;
      
      public function ChestNotificationSettingsUI(param1:WiredChestController, param2:PresetManager)
      {
         super(param1.roomEvents,param2);
         _SafeStr_7346 = new _SafeCls_2477(onUpdateSuccess);
         param1.addMessageEvent(_SafeStr_7346);
         _chestController = param1;
         var _loc12_:WiredStyle = param2.wiredStyle;
         var _loc13_:UsageInfoSection = param2.createUsageInfoSection("${wiredchests.notification_settings.notification_info.desc}",true,"${wiredchests.notification_settings.notification_info}");
         var _loc3_:Array = [new CheckboxOptionParam("${wiredchests.notification_settings.enable_notifications.generic.0}",0),new CheckboxOptionParam("${wiredchests.notification_settings.enable_notifications.generic.1}",1)];
         var _loc8_:Array = [new CheckboxOptionParam("${wiredchests.notification_settings.enable_notifications.wired.0}",0),new CheckboxOptionParam("${wiredchests.notification_settings.enable_notifications.wired.1}",1),new CheckboxOptionParam("${wiredchests.notification_settings.enable_notifications.wired.2}",2)];
         _SafeStr_5883 = param2.createCheckboxGroup(_loc3_);
         _SafeStr_5480 = param2.createCheckboxGroup(_loc8_);
         var _loc5_:SectionPreset = param2.createSection("${wiredchests.notification_settings.enable_notifications.generic}",_SafeStr_5883);
         _loc5_.splitterVisible = false;
         _SafeStr_7002 = param2.createSection("${wiredchests.notification_settings.enable_notifications.wired}",_SafeStr_5480);
         var _loc10_:SimpleListViewPreset = param2.createSimpleListView(true,[_loc5_,_SafeStr_7002]);
         _loc10_.spacing = _loc12_.sectionSpacing;
         var _loc14_:BorderSection = param2.createBorderSection("${wiredchests.notification_settings.enable_notifications}",_loc10_);
         var _loc7_:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
         _loc7_.push(new ExpandableDropdownOption(0,"${wiredchests.notification_settings.notification_mode.when.0}"));
         _loc7_.push(new ExpandableDropdownOption(1,"${wiredchests.notification_settings.notification_mode.when.1}"));
         _notificationMode = param2.createDropdown(new DropdownParam("${wiredchests.notification_settings.notification_mode.when}",_loc7_));
         var _loc4_:SectionPreset = param2.createSection("${wiredchests.notification_settings.notification_mode.when}",_notificationMode);
         _loc4_.splitterVisible = false;
         var _loc11_:BorderSection = param2.createBorderSection("${wiredchests.notification_settings.notification_mode}",_loc4_);
         var _loc9_:int = Capabilities.screenResolutionY / 2.4;
         var _loc15_:ListScrollParams = new ListScrollParams(false,320,_loc9_,true);
         framePreset = param2.createFramePreset([_loc13_,_loc14_,_loc11_,footerPreset],onCloseClicked,null,-1,false,false,_loc15_);
         framePreset.resizeToWidth(350);
      }
      
      private function onUpdateSuccess(param1:_SafeCls_2477) : void
      {
         if(param1.getParser().chestId == _chestId && param1.getParser().isNotificationPreferences)
         {
            hideFrame();
         }
      }
      
      public function set chestType(param1:int) : void
      {
         _chestType = param1;
         var _loc2_:String = localization.getLocalization("wiredchests." + (param1 == _SafeCls_4300.TYPE_FURNI ? "furni" : "coin") + "_chest");
         framePreset.title = localization.getLocalizationWithParams("wiredchests.notification_settings.title","","chest_type",_loc2_);
      }
      
      public function onEdit(param1:int, param2:int, param3:_SafeCls_481) : void
      {
         chestType = param2;
         _chestId = param1;
         var _loc6_:Boolean = param3.getValue("notification_chest_full") == "1";
         var _loc7_:Boolean = param3.getValue("notification_donation") == "1";
         var _loc8_:Boolean = param3.getValue("notification_someone_withdraws") == "1";
         var _loc5_:Boolean = param3.getValue("notification_chest_empty") == "1";
         var _loc10_:Boolean = param3.getValue("notification_wired_transaction") == "1";
         var _loc4_:int = param3.getValue("notify_mode");
         var _loc9_:Boolean = param3.getValue("is_wired_enabled") == "1";
         _SafeStr_5883._SafeStr_4547(0).selected = _loc6_;
         _SafeStr_5883._SafeStr_4547(1).selected = _loc7_;
         _SafeStr_5480._SafeStr_4547(0).selected = _loc8_;
         _SafeStr_5480._SafeStr_4547(1).selected = _loc5_;
         _SafeStr_5480._SafeStr_4547(2).selected = _loc10_;
         _notificationMode.selectedId = _loc4_;
         _SafeStr_7002.disabled = !_loc9_;
         showFrame();
      }
      
      override public function onSaveClicked() : void
      {
         _chestController.send(new _SafeCls_2819(_chestId,_notificationMode.selectedId,_SafeStr_5883._SafeStr_4547(0).selected,_SafeStr_5883._SafeStr_4547(1).selected,_SafeStr_5480._SafeStr_4547(0).selected,_SafeStr_5480._SafeStr_4547(1).selected,_SafeStr_5480._SafeStr_4547(2).selected));
      }
      
      public function get chestController() : WiredChestController
      {
         return _chestController;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _chestController.removeMessageEvent(_SafeStr_7346);
         _SafeStr_7346 = null;
         _SafeStr_5883 = null;
         _SafeStr_7002 = null;
         _SafeStr_5480 = null;
         _notificationMode = null;
         _chestController = null;
         _chestType = 0;
         _chestId = -1;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2477 = "_-E22"
 * @identifier _SafeCls_2819 = "_-g1t"
 * @identifier _SafeCls_4300 = "_-31T"
 * @identifier _SafePkg_2417 = "_-I2R"
 * @identifier _SafePkg_2478 = "_-V1N"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_5480 = "_-12k"
 * @identifier _SafeStr_5883 = "_-T2z"
 * @identifier _SafeStr_7002 = "_-R2F"
 * @identifier _SafeStr_7346 = "_-71O"
 */
