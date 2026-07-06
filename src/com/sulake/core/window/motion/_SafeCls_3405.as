package com.sulake.core.window.motion
{
   import com.sulake.core._SafeCls_48;
   import com.sulake.core.window._SafeCls_1728;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   use namespace friend;
   
   public class _SafeCls_3405
   {
      
      private static var _IS_UPDATING:Boolean;
      
      private static const _SafeStr_5676:Vector.<Motion> = new Vector.<Motion>();
      
      private static const _SafeStr_5025:Vector.<Motion> = new Vector.<Motion>();
      
      private static const _SafeStr_8175:Vector.<Motion> = new Vector.<Motion>();
      
      private static const _TIMER:Timer = new Timer(1000 / _SafeCls_48.instance.displayObjectContainer.stage.frameRate,0);
      
      public function _SafeCls_3405()
      {
         super();
      }
      
      public static function runMotion(param1:Motion) : Motion
      {
         if(_SafeStr_5025.indexOf(param1) == -1 && _SafeStr_5676.indexOf(param1) == -1)
         {
            if(_IS_UPDATING)
            {
               _SafeStr_5676.push(param1);
            }
            else
            {
               _SafeStr_5025.push(param1);
               param1.start();
            }
            startTimer();
         }
         return param1;
      }
      
      public static function removeMotion(param1:Motion) : void
      {
         var _loc2_:int = _SafeStr_5025.indexOf(param1);
         if(_loc2_ > -1)
         {
            if(_IS_UPDATING)
            {
               _loc2_ = _SafeStr_8175.indexOf(param1);
               if(_loc2_ == -1)
               {
                  _SafeStr_8175.push(param1);
               }
            }
            else
            {
               _SafeStr_5025.splice(_loc2_,1);
               if(param1.running)
               {
                  param1.stop();
               }
               if(_SafeStr_5025.length == 0)
               {
                  stopTimer();
               }
            }
         }
         else
         {
            _loc2_ = _SafeStr_5676.indexOf(param1);
            if(_loc2_ > -1)
            {
               _SafeStr_5676.splice(_loc2_,1);
            }
         }
      }
      
      public static function getMotionByTag(param1:String) : Motion
      {
         var _loc2_:* = null;
         for each(_loc2_ in _SafeStr_5025)
         {
            if(_loc2_.tag == param1)
            {
               return _loc2_;
            }
         }
         for each(_loc2_ in _SafeStr_5676)
         {
            if(_loc2_.tag == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public static function getMotionByTarget(param1:_SafeCls_1728) : Motion
      {
         var _loc2_:* = null;
         for each(_loc2_ in _SafeStr_5025)
         {
            if(_loc2_.target == param1)
            {
               return _loc2_;
            }
         }
         for each(_loc2_ in _SafeStr_5676)
         {
            if(_loc2_.target == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public static function getMotionByTagAndTarget(param1:String, param2:_SafeCls_1728) : Motion
      {
         var _loc3_:* = null;
         for each(_loc3_ in _SafeStr_5025)
         {
            if(_loc3_.tag == param1 && _loc3_.target == param2)
            {
               return _loc3_;
            }
         }
         for each(_loc3_ in _SafeStr_5676)
         {
            if(_loc3_.tag == param1 && _loc3_.target == param2)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function get isRunning() : Boolean
      {
         return _TIMER ? _TIMER.running : false;
      }
      
      public static function get isUpdating() : Boolean
      {
         return _IS_UPDATING;
      }
      
      private static function onTick(param1:TimerEvent) : void
      {
         var _loc2_:Motion = null;
         _IS_UPDATING = true;
         var _loc3_:int = getTimer();
         while(true)
         {
            _loc2_ = _SafeStr_5676.pop();
            if(_loc2_ == null)
            {
               break;
            }
            _SafeStr_5025.push(_loc2_);
         }
         while(true)
         {
            _loc2_ = _SafeStr_8175.pop();
            if(_loc2_ == null)
            {
               break;
            }
            _SafeStr_5025.splice(_SafeStr_5025.indexOf(_loc2_),1);
            if(_loc2_.running)
            {
               _loc2_.stop();
            }
         }
         for each(_loc2_ in _SafeStr_5025)
         {
            if(_loc2_.running)
            {
               _loc2_.tick(_loc3_);
               if(_loc2_.complete)
               {
                  removeMotion(_loc2_);
               }
            }
            else
            {
               removeMotion(_loc2_);
            }
         }
         if(_SafeStr_5025.length == 0)
         {
            stopTimer();
         }
         _IS_UPDATING = false;
      }
      
      private static function startTimer() : void
      {
         if(!_TIMER.running)
         {
            _TIMER.addEventListener("timer",onTick);
            _TIMER.start();
         }
      }
      
      private static function stopTimer() : void
      {
         if(_TIMER.running)
         {
            _TIMER.removeEventListener("timer",onTick);
            _TIMER.stop();
         }
      }
      
      public function getNumRunningMotions(param1:_SafeCls_1728) : int
      {
         var _loc2_:int = 0;
         for each(var _loc3_ in _SafeStr_5025)
         {
            if(_loc3_.target == param1)
            {
               _loc2_++;
            }
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-YQ"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_3405 = "_-V25"
 * @identifier _SafeStr_5025 = "_-e15"
 * @identifier _SafeStr_5676 = "_-32L"
 * @identifier _SafeStr_8175 = "_-n1G"
 */
