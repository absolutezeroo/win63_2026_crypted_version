package com.sulake.core.window.utils
{
   public class _SafeCls_4490 implements _SafeCls_2083
   {
      
      protected var _SafeStr_4642:Vector.<_SafeCls_1962> = new Vector.<_SafeCls_1962>();
      
      public function _SafeCls_4490()
      {
         super();
      }
      
      public function get numChildren() : int
      {
         return _SafeStr_4642.length;
      }
      
      public function getChildAt(param1:int) : _SafeCls_1962
      {
         return _SafeStr_4642[param1];
      }
      
      public function getChildByID(param1:int) : _SafeCls_1962
      {
         var _loc2_:* = null;
         for each(_loc2_ in _SafeStr_4642)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getChildByName(param1:String) : _SafeCls_1962
      {
         var _loc2_:* = null;
         for each(_loc2_ in _SafeStr_4642)
         {
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getChildIndex(param1:_SafeCls_1962) : int
      {
         return _SafeStr_4642.indexOf(param1);
      }
      
      public function groupChildrenWithID(param1:uint, param2:Array) : uint
      {
         var _loc4_:* = null;
         var _loc3_:uint = 0;
         for each(_loc4_ in _SafeStr_4642)
         {
            if(_loc4_.id == param1)
            {
               param2.push(_loc4_);
               _loc3_++;
            }
         }
         return _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1962 = "_-l0"
 * @identifier _SafeCls_2083 = "_-Bx"
 * @identifier _SafeCls_4490 = "_-62g"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
