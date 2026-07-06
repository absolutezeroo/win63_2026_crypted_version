package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.utils.ChronoFieldRangeFilter;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.applications.ChronoRangeFilterPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class TimeMatches extends _SafeCls_4314
   {
      
      private static var SECONDS_CONTAINER_NAME:String = "second";
      
      private static var MINUTES_CONTAINER_NAME:String = "minute";
      
      private static var HOURS_CONTAINER_NAME:String = "hour";
      
      private var _SafeStr_8002:ChronoRangeFilterPreset;
      
      private var _SafeStr_7835:ChronoRangeFilterPreset;
      
      private var _SafeStr_8287:ChronoRangeFilterPreset;
      
      public function TimeMatches()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ConditionCodes.TIME_MATCHES;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc4_:String = l("time.skip");
         var _loc6_:String = l("time.exact");
         var _loc9_:String = l("time.range");
         _SafeStr_8287 = param1.createChronoRangeFilter(_loc4_,_loc6_,_loc9_,0,0,23,25);
         _SafeStr_7835 = param1.createChronoRangeFilter(_loc4_,_loc6_,_loc9_,0,0,59,25);
         _SafeStr_8002 = param1.createChronoRangeFilter(_loc4_,_loc6_,_loc9_,0,0,59,25);
         var _loc8_:SectionPreset = param1.createSection(l("time.hour_selection"),_SafeStr_8287);
         var _loc10_:SectionPreset = param1.createSection(l("time.minute_selection"),_SafeStr_7835);
         var _loc5_:SectionPreset = param1.createSection(l("time.second_selection"),_SafeStr_8002);
         var _loc7_:SectionPreset = createTimezoneSection(param1);
         param3.addElements(_loc8_,_loc10_,_loc5_,_loc7_);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         super.onEditStart(param1);
         var _loc9_:int = int(param1.intParams[0]);
         var _loc7_:int = int(param1.intParams[1]);
         var _loc2_:int = int(param1.intParams[2]);
         var _loc3_:int = int(param1.intParams[3]);
         var _loc10_:int = int(param1.intParams[4]);
         var _loc5_:int = int(param1.intParams[5]);
         var _loc8_:int = int(param1.intParams[6]);
         var _loc4_:int = int(param1.intParams[7]);
         var _loc6_:int = int(param1.intParams[8]);
         _SafeStr_8002.applyFilter(new ChronoFieldRangeFilter(SECONDS_CONTAINER_NAME,_loc9_ == 1,_loc3_,_loc10_,0));
         _SafeStr_7835.applyFilter(new ChronoFieldRangeFilter(MINUTES_CONTAINER_NAME,_loc7_ == 1,_loc5_,_loc8_,0));
         _SafeStr_8287.applyFilter(new ChronoFieldRangeFilter(HOURS_CONTAINER_NAME,_loc2_ == 1,_loc4_,_loc6_,0));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         var _loc3_:ChronoFieldRangeFilter = _SafeStr_8002.getFilter(SECONDS_CONTAINER_NAME);
         var _loc4_:ChronoFieldRangeFilter = _SafeStr_7835.getFilter(MINUTES_CONTAINER_NAME);
         var _loc2_:ChronoFieldRangeFilter = _SafeStr_8287.getFilter(HOURS_CONTAINER_NAME);
         _loc1_.push(_loc3_.useFilter ? 1 : 0);
         _loc1_.push(_loc4_.useFilter ? 1 : 0);
         _loc1_.push(_loc2_.useFilter ? 1 : 0);
         _loc1_.push(_loc3_.min);
         _loc1_.push(_loc3_.max);
         _loc1_.push(_loc4_.min);
         _loc1_.push(_loc4_.max);
         _loc1_.push(_loc2_.min);
         _loc1_.push(_loc2_.max);
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4314 = "_-A2Z"
 * @identifier _SafeStr_7835 = "_-V2F"
 * @identifier _SafeStr_8002 = "_-v1j"
 * @identifier _SafeStr_8287 = "_-N18"
 */
