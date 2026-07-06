package com.sulake.habbo.session.product
{
   public class ProductData implements _SafeCls_1908
   {
      
      private var _SafeStr_4778:String;
      
      private var _name:String;
      
      private var _description:String = "";
      
      public function ProductData(param1:String, param2:String)
      {
         super();
         _SafeStr_4778 = param1;
         _name = param2;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get description() : String
      {
         return _description;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeStr_4778 = "_-Z2q"
 */
