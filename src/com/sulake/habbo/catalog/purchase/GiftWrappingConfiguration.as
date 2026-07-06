package com.sulake.habbo.catalog.purchase
{
   import _SafePkg_1714._SafeCls_3083;
   import _SafePkg_1716._SafeCls_1918;
   
   public class GiftWrappingConfiguration
   {
      
      private var _SafeStr_7700:Boolean = false;
      
      private var _SafeStr_8355:int;
      
      private var _stuffTypes:Array;
      
      private var _boxTypes:Array;
      
      private var _ribbonTypes:Array;
      
      private var _defaultStuffTypes:Array;
      
      public function GiftWrappingConfiguration(param1:_SafeCls_1918)
      {
         super();
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3083 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_7700 = _loc2_.isWrappingEnabled;
         _SafeStr_8355 = _loc2_.wrappingPrice;
         _stuffTypes = _loc2_.stuffTypes;
         _boxTypes = _loc2_.boxTypes;
         _ribbonTypes = _loc2_.ribbonTypes;
         _defaultStuffTypes = _loc2_.defaultStuffTypes;
      }
      
      public function get isEnabled() : Boolean
      {
         return _SafeStr_7700;
      }
      
      public function get price() : int
      {
         return _SafeStr_8355;
      }
      
      public function get stuffTypes() : Array
      {
         return _stuffTypes;
      }
      
      public function get boxTypes() : Array
      {
         return _boxTypes;
      }
      
      public function get ribbonTypes() : Array
      {
         return _ribbonTypes;
      }
      
      public function get defaultStuffTypes() : Array
      {
         return _defaultStuffTypes;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1918 = "_-nA"
 * @identifier _SafeCls_3083 = "_-eq"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_7700 = "_-p1B"
 * @identifier _SafeStr_8355 = "_-J2l"
 */
