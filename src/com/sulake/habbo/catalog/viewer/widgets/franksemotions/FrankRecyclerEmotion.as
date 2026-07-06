package com.sulake.habbo.catalog.viewer.widgets.franksemotions
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class FrankRecyclerEmotion
   {
      
      private static var _SafeStr_8220:Array = [];
      
      private var _bitmap:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_4902:Timer;
      
      private var _startTime:int;
      
      private var _SafeStr_8365:Number;
      
      private var _SafeStr_9590:Number;
      
      public function FrankRecyclerEmotion(param1:IStaticBitmapWrapperWindow)
      {
         super();
         if(_SafeStr_8220.length > 0)
         {
            _bitmap = _SafeStr_8220.pop() as IStaticBitmapWrapperWindow;
            _bitmap.y = param1.y;
         }
         else
         {
            _bitmap = param1.clone() as IStaticBitmapWrapperWindow;
         }
         var _loc3_:Array = ["franks_emotions_blush","franks_emotions_heart"];
         var _loc4_:int = Math.floor(Math.random() * _loc3_.length);
         var _loc2_:String = _loc3_[_loc4_];
         _bitmap.assetUri = _loc2_;
         _bitmap.x += Math.floor(Math.random() * 70) - 20;
         _SafeStr_9590 = -(Math.random() * 80 + 30);
         _bitmap.blend = 0;
      }
      
      public function start(param1:_SafeCls_1828) : void
      {
         param1.addChild(_bitmap);
         _startTime = getTimer();
         _SafeStr_8365 = _bitmap.y;
         _SafeStr_4902 = new Timer(16.666666666666668);
         _SafeStr_4902.addEventListener("timer",onTick);
         _SafeStr_4902.start();
      }
      
      private function onTick(param1:TimerEvent) : void
      {
         if(_bitmap.disposed)
         {
            _SafeStr_4902.stop();
            _SafeStr_4902.removeEventListener("timer",onTick);
            _SafeStr_4902 = null;
            _bitmap = null;
         }
         var _loc2_:Number = (getTimer() - _startTime) / 1000;
         var _loc3_:Number = Math.min(1,_loc2_ * 1.25);
         if(_loc3_ > _bitmap.blend + 0.1 || _bitmap.blend < 1 && _loc3_ == 1)
         {
            _bitmap.blend = _loc3_;
         }
         _bitmap.y = _SafeStr_8365 + _SafeStr_9590 * _loc2_;
         if(_bitmap.y < -50)
         {
            _SafeStr_4902.stop();
            _SafeStr_4902.removeEventListener("timer",onTick);
            _SafeStr_4902 = null;
            if(_bitmap.parent)
            {
               _bitmap.parent = null;
            }
            _SafeStr_8220.push(_bitmap);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_8220 = "_-Q2E"
 * @identifier _SafeStr_8365 = "_-KA"
 * @identifier _SafeStr_9590 = "_-61z"
 */
