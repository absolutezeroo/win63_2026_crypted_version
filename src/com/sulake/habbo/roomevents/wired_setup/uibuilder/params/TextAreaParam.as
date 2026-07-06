package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   public class TextAreaParam
   {
      
      private var _SafeStr_4970:int;
      
      private var _width:int;
      
      private var _maxLines:int;
      
      private var _SafeStr_10101:int;
      
      private var _maxCharacters:int;
      
      private var _SafeStr_9067:String;
      
      private var _SafeStr_5055:String;
      
      private var _SafeStr_9711:String;
      
      private var _SafeStr_6746:Boolean;
      
      private var _SafeStr_9856:Boolean;
      
      private var _SafeStr_8964:String;
      
      public function TextAreaParam(param1:int, param2:int = -1, param3:int = -1, param4:int = -1, param5:int = 1000, param6:String = "", param7:String = null, param8:String = null, param9:Boolean = true, param10:Boolean = false, param11:String = null)
      {
         super();
         _SafeStr_4970 = param1;
         _width = param2;
         _maxLines = param3;
         _SafeStr_10101 = param4;
         _maxCharacters = param5;
         _SafeStr_9067 = param6;
         _SafeStr_5055 = param7;
         _SafeStr_9711 = param8;
         _SafeStr_6746 = param9;
         _SafeStr_9856 = param10;
         _SafeStr_8964 = param11;
      }
      
      public function get height() : int
      {
         return _SafeStr_4970;
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get maxLines() : int
      {
         return _maxLines;
      }
      
      public function get maxCharactersPerLine() : int
      {
         return _SafeStr_10101;
      }
      
      public function get maxCharacters() : int
      {
         return _maxCharacters;
      }
      
      public function get initialText() : String
      {
         return _SafeStr_9067;
      }
      
      public function get placeholder() : String
      {
         return _SafeStr_5055;
      }
      
      public function get editable() : Boolean
      {
         return _SafeStr_6746;
      }
      
      public function get restrict() : String
      {
         return _SafeStr_9711;
      }
      
      public function get wordwrap() : Boolean
      {
         return _SafeStr_9856;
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
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_5055 = "_-X2m"
 * @identifier _SafeStr_6746 = "_-F1F"
 * @identifier _SafeStr_8964 = "_-NS"
 * @identifier _SafeStr_9067 = "_-A4"
 * @identifier _SafeStr_9711 = "_-Yg"
 * @identifier _SafeStr_9856 = "_-9t"
 * @identifier _SafeStr_10101 = "_-c3"
 */
