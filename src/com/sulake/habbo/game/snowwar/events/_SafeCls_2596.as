package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.arena.ISynchronizedGameEvent;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_2603;
   
   public class _SafeCls_2596 implements ISynchronizedGameEvent
   {
      
      private var _SafeStr_5769:Boolean = false;
      
      public function _SafeCls_2596()
      {
         super();
      }
      
      public function apply(param1:_SafeCls_2603) : void
      {
      }
      
      public function dispose() : void
      {
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2596 = "_-NO"
 * @identifier _SafeCls_2603 = "_-32R"
 * @identifier _SafeStr_5769 = "_-P3"
 */
