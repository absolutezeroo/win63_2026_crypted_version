package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   public class TextParam
   {
      
      public static const NO_COLOR_OVERRIDE:uint = 0;
      
      public static const MODE_STRETCH:int = 0;
      
      public static const MODE_MULTILINE:int = 1;
      
      public static const MODE_OVERFLOW:int = 2;
      
      public static const DEFAULT:TextParam = new TextParam(1,false);
      
      private var _mode:int;
      
      private var _SafeStr_9494:Boolean;
      
      private var _maxLines:int;
      
      private var _SafeStr_9972:Boolean;
      
      private var _SafeStr_8317:String;
      
      private var _SafeStr_9975:int = -1;
      
      private var _textColor:uint = 0;
      
      public function TextParam(param1:int, param2:Boolean = false, param3:int = 0, param4:Boolean = false, param5:String = null)
      {
         super();
         _mode = param1;
         _SafeStr_9494 = param2;
         _maxLines = param3;
         _SafeStr_9972 = param4;
         _SafeStr_8317 = param5;
      }
      
      public function get mode() : int
      {
         return _mode;
      }
      
      public function get bold() : Boolean
      {
         return _SafeStr_9494;
      }
      
      public function get maxLines() : int
      {
         return _maxLines;
      }
      
      public function get underline() : Boolean
      {
         return _SafeStr_9972;
      }
      
      public function get alignment() : String
      {
         return _SafeStr_8317;
      }
      
      public function get fontSize() : int
      {
         return _SafeStr_9975;
      }
      
      public function set fontSize(param1:int) : void
      {
         _SafeStr_9975 = param1;
      }
      
      public function get textColor() : uint
      {
         return _textColor;
      }
      
      public function set textColor(param1:uint) : void
      {
         _textColor = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8317 = "_-o1l"
 * @identifier _SafeStr_9494 = "_-i15"
 * @identifier _SafeStr_9972 = "_-FZ"
 * @identifier _SafeStr_9975 = "_-eS"
 */
