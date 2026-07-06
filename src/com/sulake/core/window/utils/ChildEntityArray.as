package com.sulake.core.window.utils
{
   public class ChildEntityArray extends _SafeCls_4490 implements IChildEntityArray
   {
      
      public function ChildEntityArray()
      {
         super();
      }
      
      public function removeChild(param1:_SafeCls_1962) : _SafeCls_1962
      {
         var _loc2_:int = _SafeStr_4642.indexOf(param1);
         if(_loc2_ < 0)
         {
            return null;
         }
         _SafeStr_4642.splice(_loc2_,1);
         return param1;
      }
      
      public function addChild(param1:_SafeCls_1962) : _SafeCls_1962
      {
         _SafeStr_4642.push(param1);
         return param1;
      }
      
      public function addChildAt(param1:_SafeCls_1962, param2:int) : _SafeCls_1962
      {
         _SafeStr_4642.splice(param2,0,param1);
         return param1;
      }
      
      public function removeChildAt(param1:int) : _SafeCls_1962
      {
         var _loc2_:_SafeCls_1962 = _SafeStr_4642[param1];
         if(_loc2_ != null)
         {
            _SafeStr_4642.splice(param1,1);
            return _loc2_;
         }
         return null;
      }
      
      public function setChildIndex(param1:_SafeCls_1962, param2:int) : void
      {
         var _loc3_:int = _SafeStr_4642.indexOf(param1);
         if(_loc3_ > -1 && param2 != _loc3_)
         {
            _SafeStr_4642.splice(_loc3_,1);
            _SafeStr_4642.splice(param2,0,param1);
         }
      }
      
      public function swapChildren(param1:_SafeCls_1962, param2:_SafeCls_1962) : void
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:_SafeCls_1962 = null;
         var _loc4_:int = 0;
         if(param1 != null && param2 != null && param1 != param2)
         {
            _loc3_ = _SafeStr_4642.indexOf(param1);
            if(_loc3_ < 0)
            {
               return;
            }
            _loc6_ = _SafeStr_4642.indexOf(param2);
            if(_loc6_ < 0)
            {
               return;
            }
            if(_loc6_ < _loc3_)
            {
               _loc5_ = param1;
               param1 = param2;
               param2 = _loc5_;
               _loc4_ = _loc3_;
               _loc3_ = _loc6_;
               _loc6_ = _loc4_;
            }
            _SafeStr_4642.splice(_loc6_,1);
            _SafeStr_4642.splice(_loc3_,1);
            _SafeStr_4642.splice(_loc3_,0,param2);
            _SafeStr_4642.splice(_loc6_,0,param1);
         }
      }
      
      public function swapChildrenAt(param1:int, param2:int) : void
      {
         swapChildren(_SafeStr_4642[param1],_SafeStr_4642[param2]);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1962 = "_-l0"
 * @identifier _SafeCls_4490 = "_-62g"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
