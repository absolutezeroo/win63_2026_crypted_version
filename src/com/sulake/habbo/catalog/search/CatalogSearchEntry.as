package com.sulake.habbo.catalog.search
{
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   
   public class CatalogSearchEntry
   {
      
      private var _SafeStr_4620:_SafeCls_2302;
      
      private var _searchTerms:Vector.<String>;
      
      private var _productCode:String;
      
      public function CatalogSearchEntry(param1:_SafeCls_2302, param2:Vector.<String>, param3:String)
      {
         super();
         _SafeStr_4620 = param1;
         _searchTerms = param2;
         _productCode = param3;
      }
      
      public function get furniData() : _SafeCls_2302
      {
         return _SafeStr_4620;
      }
      
      public function get searchTerms() : Vector.<String>
      {
         return _searchTerms;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeStr_4620 = "_-N2o"
 */
