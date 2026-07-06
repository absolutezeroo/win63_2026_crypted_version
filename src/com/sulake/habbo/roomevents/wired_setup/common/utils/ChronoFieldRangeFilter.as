package com.sulake.habbo.roomevents.wired_setup.common.utils
{
   public class ChronoFieldRangeFilter
   {
      
      private var _name:String;
      
      private var _SafeStr_10229:Boolean;
      
      private var _min:int;
      
      private var _SafeStr_6640:int;
      
      private var _SafeStr_5242:int;
      
      public function ChronoFieldRangeFilter(param1:String, param2:Boolean, param3:int, param4:int, param5:int = 0)
      {
         super();
         this._name = param1;
         this._SafeStr_10229 = param2;
         this._min = param3;
         this._SafeStr_6640 = param4;
         this._SafeStr_5242 = param5;
      }
      
      public function get defaultValue() : int
      {
         return _SafeStr_5242;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get useFilter() : Boolean
      {
         return _SafeStr_10229;
      }
      
      public function get min() : int
      {
         return _min;
      }
      
      public function get max() : int
      {
         return _SafeStr_6640;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5242 = "_-N2l"
 * @identifier _SafeStr_6640 = "_-Pn"
 * @identifier _SafeStr_10229 = "_-N23"
 */
