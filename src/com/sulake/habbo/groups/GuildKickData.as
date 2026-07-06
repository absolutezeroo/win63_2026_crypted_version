package com.sulake.habbo.groups
{
   public class GuildKickData
   {
      
      private var _SafeStr_9098:int;
      
      private var _SafeStr_9227:int;
      
      private var _SafeStr_9784:Boolean;
      
      public function GuildKickData(param1:int, param2:int, param3:Boolean = false)
      {
         super();
         _SafeStr_9098 = param1;
         _SafeStr_9227 = param2;
         _SafeStr_9784 = param3;
      }
      
      public function get kickTargetId() : int
      {
         return _SafeStr_9098;
      }
      
      public function get kickGuildId() : int
      {
         return _SafeStr_9227;
      }
      
      public function get targetBlocked() : Boolean
      {
         return _SafeStr_9784;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9098 = "_-K2Y"
 * @identifier _SafeStr_9227 = "_-V8"
 * @identifier _SafeStr_9784 = "_-U1n"
 */
