package com.sulake.core.window.motion
{
   import flash.utils.getTimer;
   
   use namespace friend;
   
   public class Wait extends Motion
   {
      
      private var _SafeStr_7190:int;
      
      private var _SafeStr_10008:int;
      
      public function Wait(param1:int)
      {
         super(null);
         _SafeStr_10008 = param1;
      }
      
      override public function get running() : Boolean
      {
         return _SafeStr_5444;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _SafeStr_4819 = false;
         _SafeStr_7190 = getTimer();
      }
      
      override friend function tick(param1:int) : void
      {
         _SafeStr_4819 = param1 - _SafeStr_7190 >= _SafeStr_10008;
         if(_SafeStr_4819)
         {
            stop();
         }
         super.friend::tick(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4819 = "_-T1C"
 * @identifier _SafeStr_5444 = "_-62Y"
 * @identifier _SafeStr_7190 = "_-U17"
 * @identifier _SafeStr_10008 = "_-X2I"
 */
