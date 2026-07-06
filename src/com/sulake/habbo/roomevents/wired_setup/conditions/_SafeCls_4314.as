package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   
   public class _SafeCls_4314 extends DefaultConditionType
   {
      
      private var _SafeStr_8401:String = "";
      
      private var _timezoneDropdown:DropdownPreset;
      
      private var _SafeStr_7358:SectionPreset;
      
      private var _timezoneValues:Vector.<String>;
      
      public function _SafeCls_4314()
      {
         super();
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc2_:String = param1.stringParam == "" ? _SafeStr_8401 : param1.stringParam;
         updateTimezoneOptions(_loc2_);
      }
      
      protected function createTimezoneSection(param1:PresetManager) : SectionPreset
      {
         _timezoneDropdown = param1.createDropdown(new DropdownParam(loc("wiredfurni.tooltip.timezone"),buildTimezoneOptions(_SafeStr_8401)));
         _SafeStr_7358 = param1.createSection(l("time.timezone_selection"),_timezoneDropdown);
         _SafeStr_7358.visible = _timezoneValues != null && _timezoneValues.length > 1;
         return _SafeStr_7358;
      }
      
      private function updateTimezoneOptions(param1:String) : void
      {
         if(_timezoneDropdown == null)
         {
            buildTimezoneOptions(param1);
            return;
         }
         var _loc3_:Vector.<ExpandableDropdownOption> = buildTimezoneOptions(param1);
         var _loc2_:int = _loc3_.length > 0 ? 0 : -1;
         _timezoneDropdown.reinit(_loc3_,_loc2_);
         if(_SafeStr_7358 != null)
         {
            _SafeStr_7358.visible = _loc3_.length > 1;
         }
      }
      
      private function buildTimezoneOptions(param1:String) : Vector.<ExpandableDropdownOption>
      {
         var _loc4_:int = 0;
         var _loc2_:Vector.<String> = getTimezones(param1);
         _timezoneValues = _loc2_;
         var _loc3_:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_.push(new ExpandableDropdownOption(_loc4_,_loc2_[_loc4_]));
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function getTimezones(param1:String) : Vector.<String>
      {
         var _loc6_:int = 0;
         var _loc5_:String = null;
         var _loc3_:_SafeCls_49 = roomEvents.roomEngine as _SafeCls_49;
         var _loc2_:Array = (_loc3_ == null ? null : _loc3_.getProperty("wired.timezones")) == null || null == "" ? ["UTC"] : null.split(",");
         var _loc7_:Vector.<String> = new Vector.<String>();
         if(param1 != "")
         {
            _loc7_.push(param1);
         }
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc5_ = _loc2_[_loc6_];
            if(_loc5_ != param1)
            {
               _loc7_.push(_loc5_);
            }
            _loc6_++;
         }
         return _loc7_;
      }
      
      override public function readStringParamFromForm() : String
      {
         if(_timezoneDropdown == null || _timezoneValues == null)
         {
            return "";
         }
         var _loc1_:int = _timezoneDropdown.selectedId;
         if(_loc1_ < 0 || _loc1_ >= _timezoneValues.length)
         {
            return "";
         }
         var _loc2_:String = _timezoneValues[_loc1_];
         _SafeStr_8401 = _loc2_;
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4314 = "_-A2Z"
 * @identifier _SafeStr_7358 = "_-fw"
 * @identifier _SafeStr_8401 = "_-cG"
 */
