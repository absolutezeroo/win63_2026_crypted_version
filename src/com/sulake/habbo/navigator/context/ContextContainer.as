package com.sulake.habbo.navigator.context
{
   import _SafePkg_1845._SafeCls_2049;
   import _SafePkg_1845._SafeCls_3309;
   import _SafePkg_1814._SafeCls_2232;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   
   public class ContextContainer
   {
      
      private var _navigator:HabboNewNavigator;
      
      private var _SafeStr_6748:_SafeCls_481;
      
      private var _savedSearches:Vector.<_SafeCls_2049> = new Vector.<_SafeCls_2049>();
      
      public function ContextContainer(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function hasContextFor(param1:String) : Boolean
      {
         if(!_SafeStr_6748)
         {
            return false;
         }
         return _SafeStr_6748.hasKey(param1);
      }
      
      public function initialize(param1:_SafeCls_2232) : void
      {
         _SafeStr_6748 = new _SafeCls_481();
         for each(var _loc2_ in param1.topLevelContexts)
         {
            _SafeStr_6748.add(_loc2_.searchCode,_loc2_.quickLinks);
         }
      }
      
      public function getTopLevelSearches() : Array
      {
         return _SafeStr_6748.getKeys();
      }
      
      public function get savedSearches() : Vector.<_SafeCls_2049>
      {
         return _savedSearches;
      }
      
      public function set savedSearches(param1:Vector.<_SafeCls_2049>) : void
      {
         _savedSearches = param1;
      }
      
      public function isReady() : Boolean
      {
         return _SafeStr_6748 != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2049 = "_-YH"
 * @identifier _SafeCls_2232 = "_-E1Q"
 * @identifier _SafeCls_3309 = "_-ci"
 * @identifier _SafePkg_1814 = "_-N2n"
 * @identifier _SafePkg_1845 = "_-72i"
 * @identifier _SafeStr_6748 = "_-O28"
 */
