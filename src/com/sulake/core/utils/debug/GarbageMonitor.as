package com.sulake.core.utils.debug
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.utils.Dictionary;
   
   public class GarbageMonitor implements _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_6324:Dictionary;
      
      public function GarbageMonitor()
      {
         super();
         _SafeStr_6324 = new Dictionary(true);
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            for each(var _loc1_ in _SafeStr_6324)
            {
               delete _SafeStr_6324[_loc1_];
            }
            _SafeStr_6324 = null;
            _disposed = true;
         }
      }
      
      public function insert(param1:Object, param2:String = null) : void
      {
         _SafeStr_6324[param1] = param2 == null ? param1.toString() : param2;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get list() : Array
      {
         var _loc1_:Array = [];
         for each(var _loc2_ in _SafeStr_6324)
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
 * @identifier _SafeStr_6324 = "_-E2J"
 */
