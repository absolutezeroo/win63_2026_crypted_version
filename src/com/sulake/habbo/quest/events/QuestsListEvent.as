package com.sulake.habbo.quest.events
{
   import flash.events.Event;
   
   public class QuestsListEvent extends Event
   {
      
      public static const QUESTS_SEASONAL:String = "qe_quests_seasonal";
      
      public static const QUESTS:String = "qu_quests";
      
      private var _SafeStr_5897:Array;
      
      private var _SafeStr_9027:Boolean;
      
      public function QuestsListEvent(param1:String, param2:Array, param3:Boolean, param4:Boolean = false, param5:Boolean = false)
      {
         super(param1,param4,param5);
         _SafeStr_5897 = param2;
      }
      
      public function get quests() : Array
      {
         return _SafeStr_5897;
      }
      
      public function get openWindow() : Boolean
      {
         return _SafeStr_9027;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5897 = "_-S20"
 * @identifier _SafeStr_9027 = "_-X17"
 */
