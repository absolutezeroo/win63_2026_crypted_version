package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.arena._SafeCls_2603;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowballMachineGameObject;
   
   public class MachineCreatesSnowballEvent extends _SafeCls_2596
   {
      
      private var _SafeStr_7176:SnowballMachineGameObject;
      
      public function MachineCreatesSnowballEvent(param1:SnowballMachineGameObject)
      {
         super();
         _SafeStr_7176 = param1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_7176 = null;
      }
      
      override public function apply(param1:_SafeCls_2603) : void
      {
         if(_SafeStr_7176)
         {
            _SafeStr_7176.createSnowball();
         }
         else
         {
            HabboGamesCom.log("Too early for this stuff..");
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2596 = "_-NO"
 * @identifier _SafeCls_2603 = "_-32R"
 * @identifier _SafeStr_7176 = "_-D2z"
 */
