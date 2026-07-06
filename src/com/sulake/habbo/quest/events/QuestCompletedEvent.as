package com.sulake.habbo.quest.events
{
   import _SafePkg_1976._SafeCls_1975;
   import flash.events.Event;
   
   public class QuestCompletedEvent extends Event
   {
      
      public static const QUEST_SEASONAL:String = "qce_seasonal";
      
      private var _SafeStr_8170:_SafeCls_1975;
      
      public function QuestCompletedEvent(param1:String, param2:_SafeCls_1975, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         _SafeStr_8170 = param2;
      }
      
      public function get questData() : _SafeCls_1975
      {
         return _SafeStr_8170;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1975 = "_-U1x"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_8170 = "_-51S"
 */
