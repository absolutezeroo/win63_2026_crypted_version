package com.sulake.habbo.inventory.effects
{
   import com.sulake.habbo.inventory.common.IThumbListDataProvider;
   
   public class EffectListProxy implements IThumbListDataProvider
   {
      
      private var _SafeStr_4570:EffectsModel;
      
      private var _SafeStr_4691:int;
      
      public function EffectListProxy(param1:EffectsModel, param2:int)
      {
         super();
         _SafeStr_4570 = param1;
         _SafeStr_4691 = param2;
      }
      
      public function dispose() : void
      {
         _SafeStr_4570 = null;
      }
      
      public function getDrawableList() : Array
      {
         return _SafeStr_4570.getEffects(_SafeStr_4691);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4691 = "_-bS"
 */
