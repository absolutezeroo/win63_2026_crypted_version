package com.sulake.core.window.iterators
{
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.utils.IIterator;
   import flash.utils.Proxy;
   import flash.utils.flash_proxy;
   
   use namespace flash_proxy;
   
   public class ContainerIterator extends Proxy implements IIterator
   {
      
      private var _SafeStr_5288:WindowController;
      
      public function ContainerIterator(param1:WindowController)
      {
         super();
         _SafeStr_5288 = param1;
      }
      
      public function get length() : uint
      {
         return _SafeStr_5288.numChildren;
      }
      
      public function indexOf(param1:*) : int
      {
         return _SafeStr_5288.getChildIndex(param1);
      }
      
      override flash_proxy function getProperty(param1:*) : *
      {
         return _SafeStr_5288.getChildAt(uint(param1));
      }
      
      override flash_proxy function setProperty(param1:*, param2:*) : void
      {
         var _loc3_:_SafeCls_1728 = null;
         _loc3_ = param2 as _SafeCls_1728;
         var _loc4_:int = _SafeStr_5288.getChildIndex(_loc3_);
         if(_loc4_ == param1)
         {
            return;
         }
         if(_loc4_ > -1)
         {
            _SafeStr_5288.removeChild(_loc3_);
         }
         _SafeStr_5288.addChildAt(_loc3_,uint(param1));
      }
      
      override flash_proxy function nextNameIndex(param1:int) : int
      {
         return param1 < _SafeStr_5288.numChildren ? param1 + 1 : 0;
      }
      
      override flash_proxy function nextValue(param1:int) : *
      {
         return _SafeStr_5288.getChildAt(uint(param1) - 1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_5288 = "_-618"
 */
