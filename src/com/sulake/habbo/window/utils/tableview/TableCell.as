package com.sulake.habbo.window.utils.tableview
{
   public class TableCell
   {
      
      public static var _SafeStr_4589:int = 0;
      
      public static var _SafeStr_6167:int = 1;
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_4697:Object;
      
      private var _SafeStr_8923:Boolean;
      
      private var _SafeStr_8803:Boolean;
      
      private var _SafeStr_10062:String;
      
      private var _linkClickCallback:Function;
      
      private var _highlightOnChange:Boolean;
      
      private var _SafeStr_9272:String;
      
      private var _textColor:int;
      
      private var _SafeStr_9777:String;
      
      private var _extraBtnCallback:Function;
      
      public function TableCell(param1:int, param2:Object, param3:Boolean = false, param4:Boolean = false, param5:String = null, param6:Function = null, param7:Boolean = false, param8:String = null, param9:uint = 0)
      {
         super();
         _SafeStr_4778 = param1;
         _SafeStr_4697 = param2;
         _SafeStr_8803 = param3;
         _SafeStr_8923 = param4;
         _linkClickCallback = param6;
         if(param5 == null && (param3 || param4))
         {
            param5 = param2 as String;
         }
         _SafeStr_10062 = param5;
         _highlightOnChange = param7;
         _SafeStr_9272 = param8;
         _textColor = param9;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get isEditable() : Boolean
      {
         return _SafeStr_8803;
      }
      
      public function get contents() : Object
      {
         return _SafeStr_4697;
      }
      
      public function get isInspectable() : Boolean
      {
         return _SafeStr_8923;
      }
      
      public function get textFieldValue() : String
      {
         return _SafeStr_10062;
      }
      
      public function get linkClickCallback() : Function
      {
         return _linkClickCallback;
      }
      
      public function get highlightOnChange() : Boolean
      {
         return _highlightOnChange;
      }
      
      public function get tooltipText() : String
      {
         return _SafeStr_9272;
      }
      
      public function get textColor() : int
      {
         return _textColor;
      }
      
      public function setExtraBtn(param1:String, param2:Function) : *
      {
         _SafeStr_9777 = param1;
         _extraBtnCallback = param2;
      }
      
      public function get extraBtn() : String
      {
         return _SafeStr_9777;
      }
      
      public function get extraBtnCallback() : Function
      {
         return _extraBtnCallback;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_4697 = "_-P1x"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_6167 = "_-X2c"
 * @identifier _SafeStr_8803 = "_-8k"
 * @identifier _SafeStr_8923 = "_-Pg"
 * @identifier _SafeStr_9272 = "_-81p"
 * @identifier _SafeStr_9777 = "_-H28"
 * @identifier _SafeStr_10062 = "_-12s"
 */
