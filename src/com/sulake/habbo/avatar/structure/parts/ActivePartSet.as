package com.sulake.habbo.avatar.structure.parts
{
   public class ActivePartSet
   {
      
      private var _SafeStr_4872:String;
      
      private var _SafeStr_4939:Array;
      
      public function ActivePartSet(param1:XML)
      {
         super();
         _SafeStr_4872 = String(param1.@id);
         _SafeStr_4939 = [];
         for each(var _loc2_ in param1.activePart)
         {
            _SafeStr_4939.push(String(_loc2_["set-type"]));
         }
      }
      
      public function get parts() : Array
      {
         return _SafeStr_4939;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4939 = "_-G1r"
 */
