package com.sulake.habbo.utils.animation
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class DelayedCall extends EventDispatcher implements _SafeCls_1977
   {
      
      private static var _SafeStr_7585:Vector.<DelayedCall> = new Vector.<DelayedCall>(0);
      
      private var mCurrentTime:Number;
      
      private var mTotalTime:Number;
      
      private var mCall:Function;
      
      private var _SafeStr_7651:Array;
      
      private var _SafeStr_5250:int;
      
      public function DelayedCall(param1:Function, param2:Number, param3:Array = null)
      {
         super();
         reset(param1,param2,param3);
      }
      
      internal static function fromPool(param1:Function, param2:Number, param3:Array = null) : DelayedCall
      {
         if(_SafeStr_7585.length)
         {
            return _SafeStr_7585.pop().reset(param1,param2,param3);
         }
         return new DelayedCall(param1,param2,param3);
      }
      
      internal static function toPool(param1:DelayedCall) : void
      {
         param1.mCall = null;
         param1._SafeStr_7651 = null;
         param1.removeEventListeners();
         _SafeStr_7585.push(param1);
      }
      
      public function reset(param1:Function, param2:Number, param3:Array = null) : DelayedCall
      {
         mCurrentTime = 0;
         mTotalTime = Math.max(param2,0.0001);
         mCall = param1;
         _SafeStr_7651 = param3;
         _SafeStr_5250 = 1;
         return this;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:Function = null;
         var _loc3_:Array = null;
         var _loc4_:Number = mCurrentTime;
         mCurrentTime += param1;
         if(mCurrentTime > mTotalTime)
         {
            mCurrentTime = mTotalTime;
         }
         if(_loc4_ < mTotalTime && mCurrentTime >= mTotalTime)
         {
            if(_SafeStr_5250 == 0 || _SafeStr_5250 > 1)
            {
               mCall.apply(null,_SafeStr_7651);
               if(_SafeStr_5250 > 0)
               {
                  _SafeStr_5250 -= 1;
               }
               mCurrentTime = 0;
               advanceTime(_loc4_ + param1 - mTotalTime);
            }
            else
            {
               _loc2_ = mCall;
               _loc3_ = _SafeStr_7651;
               dispatchEvent(new Event("REMOVE_FROM_JUGGLER"));
               _loc2_.apply(null,_loc3_);
            }
         }
      }
      
      public function complete() : void
      {
         var _loc1_:Number = mTotalTime - mCurrentTime;
         if(_loc1_ > 0)
         {
            advanceTime(_loc1_);
         }
      }
      
      public function get isComplete() : Boolean
      {
         return _SafeStr_5250 == 1 && mCurrentTime >= mTotalTime;
      }
      
      public function get totalTime() : Number
      {
         return mTotalTime;
      }
      
      public function get currentTime() : Number
      {
         return mCurrentTime;
      }
      
      public function get repeatCount() : int
      {
         return _SafeStr_5250;
      }
      
      public function set repeatCount(param1:int) : void
      {
         _SafeStr_5250 = param1;
      }
      
      private function removeEventListeners() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1977 = "_-jv"
 * @identifier _SafeStr_5250 = "_-d13"
 * @identifier _SafeStr_7585 = "_-M1A"
 * @identifier _SafeStr_7651 = "_-qo"
 */
