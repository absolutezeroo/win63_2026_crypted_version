package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   public class NumberInputParam
   {
      
      public static var DEFAULT:TextInputParam = new TextInputParam();
      
      private var _SafeStr_4909:int;
      
      private var _min:int;
      
      private var _SafeStr_6640:int;
      
      private var _width:int;
      
      private var _SafeStr_5198:int;
      
      private var _SafeStr_6187:Boolean;
      
      private var _SafeStr_9446:Boolean;
      
      private var _SafeStr_8964:String;
      
      public function NumberInputParam(param1:int, param2:int, param3:int, param4:int = 45, param5:int = 0, param6:Boolean = false, param7:Boolean = false, param8:String = null)
      {
         super();
         _SafeStr_4909 = param1;
         _min = param2;
         _SafeStr_6640 = param3;
         _SafeStr_5198 = param5;
         _SafeStr_6187 = param6;
         _width = param4;
         _SafeStr_9446 = param7;
         _SafeStr_8964 = param8;
      }
      
      public function get initialValue() : int
      {
         return _SafeStr_4909;
      }
      
      public function get min() : int
      {
         return _min;
      }
      
      public function get max() : int
      {
         return _SafeStr_6640;
      }
      
      public function get precision() : int
      {
         return _SafeStr_5198;
      }
      
      public function get endsWithFive() : Boolean
      {
         return _SafeStr_6187;
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get nonDecimalNotations() : Boolean
      {
         return _SafeStr_9446;
      }
      
      public function get tooltip() : String
      {
         return _SafeStr_8964;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4909 = "_-N1W"
 * @identifier _SafeStr_5198 = "_-Y1Z"
 * @identifier _SafeStr_6187 = "_-aI"
 * @identifier _SafeStr_6640 = "_-Pn"
 * @identifier _SafeStr_8964 = "_-NS"
 * @identifier _SafeStr_9446 = "_-VP"
 */
