package com.sulake.habbo.ui.widget.chooser
{
   import com.sulake.habbo.utils._SafeCls_1824;
   
   public class ChooserItem
   {
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4689:int;
      
      private var _name:String;
      
      private var _SafeStr_7636:String;
      
      private var _SafeStr_4778:int;
      
      private var _lowerCaseName:String;
      
      public function ChooserItem(param1:int, param2:int, param3:String, param4:String = null, param5:int = 0)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_4689 = param2;
         _name = param3;
         _SafeStr_7636 = param4;
         _SafeStr_4778 = param5;
         _lowerCaseName = _name.toLowerCase();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get owner() : String
      {
         if(_SafeCls_1824.isBuilderClubId(_SafeStr_4872))
         {
            return "Builders Club";
         }
         if(_SafeCls_1824.isTempId(_SafeStr_4872))
         {
            return "Temp (Wired)";
         }
         return _SafeStr_7636;
      }
      
      public function get lowerCaseName() : String
      {
         return _lowerCaseName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1824 = "_-Q1B"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7636 = "_-B2r"
 */
