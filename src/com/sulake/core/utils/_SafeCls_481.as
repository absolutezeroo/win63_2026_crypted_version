package com.sulake.core.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.utils.Dictionary;
   import flash.utils.Proxy;
   import flash.utils.flash_proxy;
   
   use namespace flash_proxy;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_481 extends Proxy implements _SafeCls_47
   {
      
      private var _length:uint;
      
      private var _SafeStr_4857:Dictionary;
      
      private var _SafeStr_4642:Array;
      
      private var _SafeStr_4948:Array;
      
      public function _SafeCls_481()
      {
         super();
         _length = 0;
         _SafeStr_4857 = new Dictionary();
         _SafeStr_4642 = [];
         _SafeStr_4948 = [];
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
         _SafeStr_4642 = null;
         _SafeStr_4948 = null;
      }
      
      public function reset() : void
      {
         _SafeStr_4857 = new Dictionary();
         _length = 0;
         _SafeStr_4642 = [];
         _SafeStr_4948 = [];
      }
      
      public function unshift(param1:*, param2:*) : Boolean
      {
         if(_SafeStr_4857[param1] != null)
         {
            return false;
         }
         _SafeStr_4857[param1] = param2;
         _SafeStr_4642.unshift(param2);
         _SafeStr_4948.unshift(param1);
         _length = _length + 1;
         return true;
      }
      
      public function add(param1:*, param2:*) : Boolean
      {
         if(_SafeStr_4857[param1] != null)
         {
            return false;
         }
         _SafeStr_4857[param1] = param2;
         _SafeStr_4642[_length] = param2;
         _SafeStr_4948[_length] = param1;
         _length = _length + 1;
         return true;
      }
      
      public function replace(param1:*, param2:*) : Boolean
      {
         if(_SafeStr_4857[param1] == null)
         {
            return false;
         }
         var _loc3_:int = _SafeStr_4948.indexOf(param1);
         _SafeStr_4857[param1] = param2;
         _SafeStr_4642[_loc3_] = param2;
         return true;
      }
      
      public function remove(param1:*) : *
      {
         var _loc2_:Object = _SafeStr_4857[param1];
         if(_loc2_ == null)
         {
            return null;
         }
         var _loc3_:int = _SafeStr_4948.indexOf(param1);
         if(_loc3_ >= 0)
         {
            _SafeStr_4642.splice(_loc3_,1);
            _SafeStr_4948.splice(_loc3_,1);
            _length = _length - 1;
         }
         delete _SafeStr_4857[param1];
         return _loc2_;
      }
      
      public function getWithIndex(param1:int) : *
      {
         if(param1 < 0 || param1 >= _length)
         {
            return null;
         }
         return _SafeStr_4642[param1];
      }
      
      public function getKey(param1:int) : *
      {
         if(param1 < 0 || param1 >= _length)
         {
            return null;
         }
         return _SafeStr_4948[param1];
      }
      
      public function getValueByIndex(param1:int) : *
      {
         if(param1 < 0 || param1 >= _length)
         {
            return null;
         }
         return _SafeStr_4642[param1];
      }
      
      public function getKeys() : Array
      {
         return _SafeStr_4948.slice();
      }
      
      public function hasKey(param1:*) : Boolean
      {
         return param1 in _SafeStr_4857;
      }
      
      public function getValue(param1:*) : *
      {
         return _SafeStr_4857[param1];
      }
      
      public function getValues() : Array
      {
         return _SafeStr_4642.slice();
      }
      
      public function hasValue(param1:*) : Boolean
      {
         return _SafeStr_4642.indexOf(param1) > -1;
      }
      
      public function indexOf(param1:*) : int
      {
         return _SafeStr_4642.indexOf(param1);
      }
      
      public function concatenate(param1:_SafeCls_481) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:Array = param1._SafeStr_4948;
         for each(_loc3_ in _loc2_)
         {
            add(_loc3_,param1[_loc3_]);
         }
      }
      
      public function clone() : _SafeCls_481
      {
         var _loc1_:_SafeCls_481 = new _SafeCls_481();
         _loc1_.concatenate(this);
         return _loc1_;
      }
      
      override flash_proxy function getProperty(param1:*) : *
      {
         if(param1 is QName)
         {
            param1 = QName(param1).localName;
         }
         return _SafeStr_4857[param1];
      }
      
      override flash_proxy function setProperty(param1:*, param2:*) : void
      {
         if(param1 is QName)
         {
            param1 = QName(param1).localName;
         }
         _SafeStr_4857[param1] = param2;
         var _loc3_:int = _SafeStr_4948.indexOf(param1);
         if(_loc3_ == -1)
         {
            _SafeStr_4642[_length] = param2;
            _SafeStr_4948[_length] = param1;
            _length = _length + 1;
         }
         else
         {
            _SafeStr_4642.splice(_loc3_,1,param2);
         }
      }
      
      override flash_proxy function nextNameIndex(param1:int) : int
      {
         return param1 < _length ? param1 + 1 : 0;
      }
      
      override flash_proxy function nextName(param1:int) : String
      {
         return _SafeStr_4948[param1 - 1];
      }
      
      override flash_proxy function nextValue(param1:int) : *
      {
         return _SafeStr_4642[param1 - 1];
      }
      
      override flash_proxy function callProperty(param1:*, ... rest) : *
      {
         return param1.localName == "toString" ? "Map" : null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_4642 = "_-r1r"
 * @identifier _SafeStr_4857 = "_-4g"
 * @identifier _SafeStr_4948 = "_-O2r"
 */
