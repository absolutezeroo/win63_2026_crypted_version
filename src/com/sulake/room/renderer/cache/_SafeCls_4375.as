package com.sulake.room.renderer.cache
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.room.renderer.utils._SafeCls_4195;
   import flash.display.BitmapData;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4375
   {
      
      private var _SafeStr_5136:_SafeCls_481;
      
      private var _SafeStr_5346:int = 0;
      
      private var _memLimit:int = 0;
      
      private var _SafeStr_8675:int = 0;
      
      private var _SafeStr_7423:int = 0;
      
      public function _SafeCls_4375(param1:int, param2:int, param3:int = 1)
      {
         super();
         _SafeStr_5136 = new _SafeCls_481();
         _memLimit = param1 * 1024 * 1024;
         _SafeStr_8675 = param2 * 1024 * 1024;
         _SafeStr_7423 = param3 * 1024 * 1024;
         if(_SafeStr_7423 < 0)
         {
            _SafeStr_7423 = 0;
         }
      }
      
      public function get memUsage() : int
      {
         return _SafeStr_5346;
      }
      
      public function get memLimit() : int
      {
         return _memLimit;
      }
      
      public function dispose() : void
      {
         var _loc1_:Array = null;
         if(_SafeStr_5136 != null)
         {
            _loc1_ = _SafeStr_5136.getKeys();
            for each(var _loc2_ in _loc1_)
            {
               if(!removeItem(_loc2_))
               {
                  _SafeCls_51.log("Failed to remove item " + _loc2_ + " from room canvas bitmap cache!");
               }
            }
            _SafeStr_5136.dispose();
            _SafeStr_5136 = null;
         }
      }
      
      public function compress() : void
      {
         var _loc1_:Array = null;
         var _loc2_:_SafeCls_4482 = null;
         var _loc3_:int = 0;
         if(memUsage > memLimit)
         {
            _loc1_ = _SafeStr_5136.getValues();
            _loc1_.sortOn("useCount",16);
            _loc1_.reverse();
            _loc3_ = _loc1_.length - 1;
            while(_loc3_ >= 0)
            {
               _loc2_ = _loc1_[_loc3_] as _SafeCls_4482;
               if(_loc2_.useCount > 1)
               {
                  break;
               }
               removeItem(_loc2_.name);
               _loc3_--;
            }
            increaseMemoryLimit();
         }
      }
      
      private function increaseMemoryLimit() : void
      {
         _memLimit += _SafeStr_7423;
         if(_memLimit > _SafeStr_8675)
         {
            _memLimit = _SafeStr_8675;
         }
      }
      
      private function removeItem(param1:String) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         var _loc2_:_SafeCls_4482 = _SafeStr_5136.getValue(param1) as _SafeCls_4482;
         if(_loc2_ != null)
         {
            if(_loc2_.useCount <= 1)
            {
               _SafeStr_5136.remove(_loc2_.name);
               _SafeStr_5346 -= _loc2_.memUsage;
               _loc2_.dispose();
               return true;
            }
            return false;
         }
         return false;
      }
      
      public function getBitmapData(param1:String) : _SafeCls_4195
      {
         var _loc2_:_SafeCls_4482 = _SafeStr_5136.getValue(param1) as _SafeCls_4482;
         if(_loc2_ == null)
         {
            return null;
         }
         var _loc3_:_SafeCls_4195 = _loc2_.bitmapData;
         if(_loc3_ != null && _loc3_.disposed)
         {
            _SafeStr_5136.remove(_loc2_.name);
            _SafeStr_5346 -= _loc2_.memUsage;
            _loc2_.dispose();
            return null;
         }
         return _loc3_;
      }
      
      public function addBitmapData(param1:String, param2:_SafeCls_4195) : void
      {
         var _loc4_:BitmapData = null;
         if(param2 == null || param2.width <= 0 || param2.height <= 0)
         {
            return;
         }
         if(param2.disposed)
         {
            return;
         }
         var _loc3_:_SafeCls_4482 = _SafeStr_5136.getValue(param1) as _SafeCls_4482;
         if(_loc3_ != null)
         {
            if(_loc3_.bitmapData == param2)
            {
               return;
            }
            _loc4_ = _loc3_.bitmapData;
            if(_loc4_ != null)
            {
               _SafeStr_5346 -= _loc4_.width * _loc4_.height * 4;
            }
            _loc3_.bitmapData = param2;
         }
         else
         {
            _loc3_ = new _SafeCls_4482(param2,param1);
            _SafeStr_5136.add(param1,_loc3_);
         }
         _SafeStr_5346 += param2.width * param2.height * 4;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_4195 = "_-s15"
 * @identifier _SafeCls_4375 = "_-H1V"
 * @identifier _SafeCls_4482 = "_-D1t"
 * @identifier _SafeStr_5136 = "_-i1o"
 * @identifier _SafeStr_5346 = "_-Ne"
 * @identifier _SafeStr_7423 = "_-D2J"
 * @identifier _SafeStr_8675 = "_-wU"
 */
