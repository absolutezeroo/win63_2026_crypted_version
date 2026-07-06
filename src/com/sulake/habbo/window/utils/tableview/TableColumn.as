package com.sulake.habbo.window.utils.tableview
{
   public class TableColumn
   {
      
      private var _SafeStr_4872:String;
      
      private var _columnName:String;
      
      private var _SafeStr_8916:Number;
      
      private var _SafeStr_8317:String;
      
      public function TableColumn(param1:String, param2:String, param3:Number, param4:String = "center")
      {
         super();
         _SafeStr_4872 = param1;
         _columnName = param2;
         _SafeStr_8916 = param3;
         if(param4 == "left")
         {
            param4 = "none";
         }
         _SafeStr_8317 = param4;
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get columnName() : String
      {
         return _columnName;
      }
      
      public function get widthFactor() : Number
      {
         return _SafeStr_8916;
      }
      
      public function get alignment() : String
      {
         return _SafeStr_8317;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_8317 = "_-o1l"
 * @identifier _SafeStr_8916 = "_-01v"
 */
