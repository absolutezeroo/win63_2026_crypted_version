package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.utils.ChronoFieldRangeFilter;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.applications.ChronoMaskFilterPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.applications.ChronoRangeFilterPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class DateMatches extends _SafeCls_4314
   {
      
      private var _SafeStr_7777:ChronoMaskFilterPreset;
      
      private var _SafeStr_7757:ChronoRangeFilterPreset;
      
      private var _SafeStr_8276:ChronoMaskFilterPreset;
      
      private var _SafeStr_7550:ChronoRangeFilterPreset;
      
      public function DateMatches()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ConditionCodes.DATE_MATCHES;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc4_:String = l("time.skip");
         var _loc5_:String = l("time.exact");
         var _loc10_:String = l("time.range");
         _SafeStr_7777 = param1.createChronoMaskFilter(buildWeekdayLabels(),2);
         _SafeStr_7757 = param1.createChronoRangeFilter(_loc4_,_loc5_,_loc10_,1,1,31,25);
         _SafeStr_8276 = param1.createChronoMaskFilter(buildMonthLabels(),3);
         _SafeStr_7550 = param1.createChronoRangeFilter(_loc4_,_loc5_,_loc10_,0,0,9999,35);
         var _loc8_:SectionPreset = param1.createSection(l("time.weekday_selection"),_SafeStr_7777);
         var _loc11_:SectionPreset = param1.createSection(l("time.day_selection"),_SafeStr_7757);
         var _loc7_:SectionPreset = param1.createSection(l("time.month_selection"),_SafeStr_8276);
         var _loc9_:SectionPreset = param1.createSection(l("time.year_selection"),_SafeStr_7550);
         var _loc6_:SectionPreset = createTimezoneSection(param1);
         param3.addElements(_loc8_,_loc11_,_loc7_,_loc9_,_loc6_);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         super.onEditStart(param1);
         var _loc8_:int = int(param1.intParams[0]);
         var _loc5_:int = int(param1.intParams[1]);
         var _loc6_:int = int(param1.intParams[2]);
         var _loc2_:int = int(param1.intParams[3]);
         var _loc7_:int = int(param1.intParams[4]);
         var _loc9_:int = int(param1.intParams[5]);
         var _loc3_:int = int(param1.intParams[6]);
         var _loc4_:int = int(param1.intParams[7]);
         _SafeStr_7777.mask = _loc6_;
         _SafeStr_7757.applyFilter(new ChronoFieldRangeFilter("day",_loc8_ == 1,_loc2_,_loc7_,1));
         _SafeStr_8276.mask = _loc9_;
         _SafeStr_7550.applyFilter(new ChronoFieldRangeFilter("year",_loc5_ == 1,_loc3_,_loc4_,0));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:ChronoFieldRangeFilter = _SafeStr_7757.getFilter("day");
         var _loc3_:ChronoFieldRangeFilter = _SafeStr_7550.getFilter("year");
         _loc1_.push(_loc2_.useFilter ? 1 : 0);
         _loc1_.push(_loc3_.useFilter ? 1 : 0);
         _loc1_.push(_SafeStr_7777.mask);
         _loc1_.push(_loc2_.min);
         _loc1_.push(_loc2_.max);
         _loc1_.push(_SafeStr_8276.mask);
         _loc1_.push(_loc3_.min);
         _loc1_.push(_loc3_.max);
         return _loc1_;
      }
      
      private function buildWeekdayLabels() : Array
      {
         var _loc1_:int = 0;
         var _loc2_:Array = [];
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            _loc2_.push(l("time.weekday." + _loc1_));
            _loc1_++;
         }
         return _loc2_;
      }
      
      private function buildMonthLabels() : Array
      {
         var _loc1_:int = 0;
         var _loc2_:Array = [];
         _loc1_ = 1;
         while(_loc1_ <= 12)
         {
            _loc2_.push(l("time.month." + _loc1_));
            _loc1_++;
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4314 = "_-A2Z"
 * @identifier _SafeStr_7550 = "_-k1x"
 * @identifier _SafeStr_7757 = "_-kx"
 * @identifier _SafeStr_7777 = "_-12C"
 * @identifier _SafeStr_8276 = "_-r1"
 */
