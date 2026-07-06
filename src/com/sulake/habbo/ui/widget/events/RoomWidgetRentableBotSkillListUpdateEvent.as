package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetRentableBotSkillListUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const SKILL_LIST:String = "RWRBSLUE_SKILL_LIST";
      
      private var _SafeStr_6226:int;
      
      private var _SafeStr_6153:Array;
      
      public function RoomWidgetRentableBotSkillListUpdateEvent(param1:int, param2:Array, param3:Boolean = false, param4:Boolean = false)
      {
         super("RWRBSLUE_SKILL_LIST",param3,param4);
         _SafeStr_6226 = param1;
         _SafeStr_6153 = param2;
      }
      
      public function get botSkillsWithCommands() : Array
      {
         return _SafeStr_6153;
      }
      
      public function get botId() : int
      {
         return _SafeStr_6226;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6153 = "_-D1G"
 * @identifier _SafeStr_6226 = "_-E1N"
 */
