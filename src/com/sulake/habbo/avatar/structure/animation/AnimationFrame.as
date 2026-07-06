package com.sulake.habbo.avatar.structure.animation
{
   public class AnimationFrame
   {
      
      private var _SafeStr_7964:int;
      
      private var _SafeStr_6807:String;
      
      public function AnimationFrame(param1:XML)
      {
         super();
         _SafeStr_7964 = parseInt(param1.@number);
         _SafeStr_6807 = param1.@assetpartdefinition;
      }
      
      public function get number() : int
      {
         return _SafeStr_7964;
      }
      
      public function get assetPartDefinition() : String
      {
         return _SafeStr_6807;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6807 = "_-928"
 * @identifier _SafeStr_7964 = "_-C1J"
 */
