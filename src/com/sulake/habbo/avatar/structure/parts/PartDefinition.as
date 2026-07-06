package com.sulake.habbo.avatar.structure.parts
{
   public class PartDefinition
   {
      
      private var _SafeStr_9110:String;
      
      private var _SafeStr_8135:String;
      
      private var _SafeStr_9426:String;
      
      private var _SafeStr_7768:Boolean;
      
      private var _SafeStr_8665:int = -1;
      
      public function PartDefinition(param1:XML)
      {
         super();
         _SafeStr_9110 = String(param1["set-type"]);
         _SafeStr_8135 = String(param1["flipped-set-type"]);
         _SafeStr_9426 = String(param1["remove-set-type"]);
         _SafeStr_7768 = false;
      }
      
      public function hasStaticId() : Boolean
      {
         return _SafeStr_8665 >= 0;
      }
      
      public function get staticId() : int
      {
         return _SafeStr_8665;
      }
      
      public function set staticId(param1:int) : void
      {
         _SafeStr_8665 = param1;
      }
      
      public function get setType() : String
      {
         return _SafeStr_9110;
      }
      
      public function get flippedSetType() : String
      {
         return _SafeStr_8135;
      }
      
      public function get removeSetType() : String
      {
         return _SafeStr_9426;
      }
      
      public function get appendToFigure() : Boolean
      {
         return _SafeStr_7768;
      }
      
      public function set appendToFigure(param1:Boolean) : void
      {
         _SafeStr_7768 = param1;
      }
      
      public function set flippedSetType(param1:String) : void
      {
         _SafeStr_8135 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7768 = "_-22K"
 * @identifier _SafeStr_8135 = "_-92O"
 * @identifier _SafeStr_8665 = "_-C2T"
 * @identifier _SafeStr_9110 = "_-S2l"
 * @identifier _SafeStr_9426 = "_-L2X"
 */
