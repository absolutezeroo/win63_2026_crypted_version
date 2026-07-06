package com.sulake.core.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2279 implements _SafeCls_47
   {
      
      private var _length:uint;
      
      private var _SafeStr_4857:Dictionary;
      
      public function _SafeCls_2279()
      {
         super();
         _length = 0;
         _SafeStr_4857 = new Dictionary();
      }
      
      public function get length() : uint
      {
         return _length;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4857 == null;
      }
      
      public function dispose() : void
      {
         _SafeStr_4857 = null;
         _length = 0;
      }
      
      public function reset() : void
      {
         _SafeStr_4857 = new Dictionary();
         _length = 0;
      }
      
      public function isEmpty() : Boolean
      {
         return _length == 0;
      }
      
      public function add(param1:*) : Boolean
      {
         if(param1 in _SafeStr_4857)
         {
            return false;
         }
         _SafeStr_4857[param1] = true;
         _length = _length + 1;
         return true;
      }
      
      public function remove(param1:*) : Boolean
      {
         if(!(param1 in _SafeStr_4857))
         {
            return false;
         }
         delete _SafeStr_4857[param1];
         _length = _length - 1;
         return true;
      }
      
      public function contains(param1:*) : Boolean
      {
         return param1 in _SafeStr_4857;
      }
      
      public function toArray() : Array
      {
         var _loc1_:Array = [];
         for(var _loc2_ in _SafeStr_4857)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2279 = "_-a2J"
 * @identifier _SafeStr_4857 = "_-4g"
 */
