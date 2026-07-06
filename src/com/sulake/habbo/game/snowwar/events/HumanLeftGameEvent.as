package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.arena._SafeCls_2603;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   
   public class HumanLeftGameEvent extends _SafeCls_2596
   {
      
      private var _SafeStr_6248:HumanGameObject;
      
      public function HumanLeftGameEvent(param1:HumanGameObject)
      {
         super();
         _SafeStr_6248 = param1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_6248 = null;
      }
      
      override public function apply(param1:_SafeCls_2603) : void
      {
         param1.putGameObjectOnDeleteList(_SafeStr_6248);
         _SafeStr_6248.onRemove();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2596 = "_-NO"
 * @identifier _SafeCls_2603 = "_-32R"
 * @identifier _SafeStr_6248 = "_-zn"
 */
