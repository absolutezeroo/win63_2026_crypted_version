package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetPurseUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const CREDIT_BALANCE:String = "RWPUE_CREDIT_BALANCE";
      
      public static const _SafeStr_10904:String = "RWPUE_PIXEL_BALANCE";
      
      public static const SHELL_BALANCE:String = "RWPUE_SHELL_BALANCE";
      
      private var _SafeStr_8545:int;
      
      public function RoomWidgetPurseUpdateEvent(param1:String, param2:int, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         _SafeStr_8545 = param2;
      }
      
      public function get balance() : int
      {
         return _SafeStr_8545;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8545 = "_-Sd"
 * @identifier _SafeStr_10904 = "_-m1P"
 */
