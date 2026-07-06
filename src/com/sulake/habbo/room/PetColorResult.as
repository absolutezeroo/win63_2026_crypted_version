package com.sulake.habbo.room
{
   public class PetColorResult
   {
      
      private static const COLOR_TAGS:Array = ["Null","Black","White","Grey","Red","Orange","Pink","Green","Lime","Blue","Light-Blue","Dark-Blue","Yellow","Brown","Dark-Brown","Beige","Cyan","Purple","Gold"];
      
      private var _SafeStr_9168:int;
      
      private var _SafeStr_8499:String;
      
      private var _SafeStr_4872:String;
      
      private var _primaryColor:int = 0;
      
      private var _secondaryColor:int = 0;
      
      private var _SafeStr_9785:Boolean = false;
      
      private var _SafeStr_8086:Array = [];
      
      public function PetColorResult(param1:int, param2:int, param3:int, param4:int, param5:String, param6:Boolean, param7:Array)
      {
         super();
         _primaryColor = param1 & 0xFFFFFF;
         _secondaryColor = param2 & 0xFFFFFF;
         _SafeStr_9168 = param3;
         _SafeStr_8499 = param4 > -1 && param4 < COLOR_TAGS.length ? COLOR_TAGS[param4] : "";
         _SafeStr_4872 = param5;
         _SafeStr_9785 = param6;
         _SafeStr_8086 = param7;
      }
      
      public function get primaryColor() : int
      {
         return _primaryColor;
      }
      
      public function get secondaryColor() : int
      {
         return _secondaryColor;
      }
      
      public function get breed() : int
      {
         return _SafeStr_9168;
      }
      
      public function get tag() : String
      {
         return _SafeStr_8499;
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get isMaster() : Boolean
      {
         return _SafeStr_9785;
      }
      
      public function get layerTags() : Array
      {
         return _SafeStr_8086;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_8086 = "_-F1D"
 * @identifier _SafeStr_8499 = "_-r3"
 * @identifier _SafeStr_9168 = "_-W2U"
 * @identifier _SafeStr_9785 = "_-2c"
 */
