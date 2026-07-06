package com.sulake.core.window.events
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime.events.EventListenerStruct;
   import com.sulake.core.window._SafeCls_1728;
   import flash.utils.Dictionary;
   
   public class WindowEventDispatcher implements _SafeCls_47
   {
      
      private static const _SafeStr_10543:uint = 0;
      
      private static const _SafeStr_11075:uint = 1;
      
      private static const _SafeStr_10755:uint = 2;
      
      protected var _disposed:Boolean = false;
      
      private var _SafeStr_5086:Dictionary = new Dictionary();
      
      private var _SafeStr_5699:uint;
      
      private var _SafeStr_6474:Error;
      
      public function WindowEventDispatcher(param1:_SafeCls_1728)
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get error() : Error
      {
         return _SafeStr_6474;
      }
      
      public function addEventListener(param1:String, param2:Function, param3:int = 0) : void
      {
         var _loc6_:Array = _SafeStr_5086[param1];
         var _loc4_:EventListenerStruct = new EventListenerStruct(param2,false,param3);
         if(!_loc6_)
         {
            _loc6_ = [_loc4_];
            _SafeStr_5086[param1] = _loc6_;
         }
         else
         {
            for each(var _loc5_ in _loc6_)
            {
               if(_loc5_.callback == param2)
               {
                  return;
               }
               if(param3 > _loc5_.priority)
               {
                  _loc6_.splice(_loc6_.indexOf(_loc5_),0,_loc4_);
                  return;
               }
            }
            _loc6_.push(_loc4_);
         }
      }
      
      public function removeEventListener(param1:String, param2:Function) : void
      {
         var _loc4_:Array = null;
         var _loc5_:* = 0;
         if(!_disposed)
         {
            _loc4_ = _SafeStr_5086[param1];
            if(_loc4_)
            {
               _loc5_ = 0;
               for each(var _loc3_ in _loc4_)
               {
                  if(_loc3_.callback == param2)
                  {
                     _loc4_.splice(_loc5_,1);
                     _loc3_.callback = null;
                     if(_loc4_.length == 0)
                     {
                        delete _SafeStr_5086[param1];
                     }
                     return;
                  }
                  _loc5_++;
               }
            }
         }
      }
      
      public function dispatchEvent(param1:_SafeCls_1884) : Boolean
      {
         var _loc3_:Array = null;
         var _loc4_:Function = null;
         var _loc5_:Array = null;
         if(!_disposed)
         {
            _SafeStr_5699 = 0;
            _loc3_ = _SafeStr_5086[param1.type];
            if(_loc3_)
            {
               _loc5_ = [];
               for each(var _loc2_ in _loc3_)
               {
                  _loc5_.push(_loc2_.callback);
               }
               while(_loc5_.length > 0)
               {
                  _loc4_ = _loc5_.shift();
                  _loc4_(param1);
               }
            }
            _SafeStr_5699 = param1.isDefaultPrevented() ? 1 : 0;
            return _SafeStr_5699 == 0;
         }
         return false;
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return _disposed ? false : _SafeStr_5086[param1] != null;
      }
      
      public function dispose() : void
      {
         var _loc2_:Array = null;
         if(!_disposed)
         {
            for(var _loc3_ in _SafeStr_5086)
            {
               _loc2_ = _SafeStr_5086[_loc3_] as Array;
               for each(var _loc1_ in _loc2_)
               {
                  _loc1_.callback = null;
               }
               delete _SafeStr_5086[_loc3_];
            }
            _SafeStr_5086 = null;
            _disposed = true;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_5086 = "_-km"
 * @identifier _SafeStr_5699 = "_-52C"
 * @identifier _SafeStr_6474 = "_-Q10"
 * @identifier _SafeStr_10543 = "_-aH"
 * @identifier _SafeStr_10755 = "_-O1B"
 * @identifier _SafeStr_11075 = "_-wF"
 */
