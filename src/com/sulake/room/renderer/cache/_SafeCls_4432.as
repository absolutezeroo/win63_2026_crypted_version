package com.sulake.room.renderer.cache
{
   [SecureSWF(rename="true")]
   public class _SafeCls_4432
   {
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_5184:_SafeCls_4095 = null;
      
      private var _sprites:_SafeCls_4172 = null;
      
      public function _SafeCls_4432(param1:String)
      {
         super();
         _SafeStr_5184 = new _SafeCls_4095(param1);
         _sprites = new _SafeCls_4172();
      }
      
      public function get location() : _SafeCls_4095
      {
         return _SafeStr_5184;
      }
      
      public function get sprites() : _SafeCls_4172
      {
         return _sprites;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5184 != null)
         {
            _SafeStr_5184.dispose();
            _SafeStr_5184 = null;
         }
         if(_sprites != null)
         {
            _sprites.dispose();
            _sprites = null;
         }
      }
      
      public function set objectId(param1:int) : void
      {
         _SafeStr_4841 = param1;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4095 = "_-a1w"
 * @identifier _SafeCls_4172 = "_-z1W"
 * @identifier _SafeCls_4432 = "_-22a"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_5184 = "_-KX"
 */
