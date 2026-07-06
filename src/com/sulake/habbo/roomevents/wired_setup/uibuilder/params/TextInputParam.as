package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   public class TextInputParam
   {
      
      public static var DEFAULT:TextInputParam = new TextInputParam();
      
      private var _SafeStr_9067:String;
      
      private var _maxCharacters:int;
      
      private var _SafeStr_5055:String;
      
      private var _width:int;
      
      private var _SafeStr_9711:String;
      
      private var _SafeStr_6746:Boolean;
      
      private var _SafeStr_8964:String;
      
      public function TextInputParam(param1:String = "", param2:int = 1000, param3:String = null, param4:int = -1, param5:String = null, param6:Boolean = true, param7:String = null)
      {
         super();
         _SafeStr_9067 = param1;
         _maxCharacters = param2;
         _SafeStr_5055 = param3;
         _width = param4;
         _SafeStr_9711 = param5;
         _SafeStr_6746 = param6;
         _SafeStr_8964 = param7;
      }
      
      public function get initialText() : String
      {
         return _SafeStr_9067;
      }
      
      public function get maxCharacters() : int
      {
         return _maxCharacters;
      }
      
      public function get placeholder() : String
      {
         return _SafeStr_5055;
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get restrict() : String
      {
         return _SafeStr_9711;
      }
      
      public function get editable() : Boolean
      {
         return _SafeStr_6746;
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
 * @identifier _SafeStr_5055 = "_-X2m"
 * @identifier _SafeStr_6746 = "_-F1F"
 * @identifier _SafeStr_8964 = "_-NS"
 * @identifier _SafeStr_9067 = "_-A4"
 * @identifier _SafeStr_9711 = "_-Yg"
 */
