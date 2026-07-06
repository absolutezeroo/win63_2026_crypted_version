package com.sulake.habbo.game.snowwar.utils
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components._SafeCls_2133;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class SnowWarAnimatedWindowElement implements _SafeCls_47
   {
      
      private var _SafeStr_5360:int;
      
      private var _SafeStr_6318:String;
      
      private var _frames:Array;
      
      private var _currentFrame:int;
      
      private var _SafeStr_4860:_SafeCls_2133;
      
      private var _SafeStr_4902:Timer;
      
      private var _disposed:Boolean = false;
      
      public function SnowWarAnimatedWindowElement(param1:_SafeCls_76, param2:_SafeCls_2133, param3:String, param4:int, param5:int = 100, param6:Boolean = false)
      {
         var _loc7_:int = 0;
         _frames = [];
         super();
         _SafeStr_4860 = param2;
         _SafeStr_6318 = param3;
         _SafeStr_5360 = param4;
         _loc7_ = 1;
         while(_loc7_ <= _SafeStr_5360)
         {
            if(param1.hasAsset(_SafeStr_6318 + _loc7_))
            {
               _frames.push(param1.getAssetByName(_SafeStr_6318 + _loc7_).content as BitmapData);
            }
            else
            {
               _frames.push(new BitmapData(1,1));
               _SafeCls_51.log("Missing asset for Snow War: " + _SafeStr_6318 + _loc7_);
            }
            _loc7_++;
         }
         if(param6)
         {
            _SafeStr_5360 += param4 - 2;
            _loc7_ = param4 - 1;
            while(_loc7_ > 1)
            {
               if(param1.hasAsset(_SafeStr_6318 + _loc7_))
               {
                  _frames.push(param1.getAssetByName(_SafeStr_6318 + _loc7_).content as BitmapData);
               }
               else
               {
                  _frames.push(new BitmapData(1,1));
                  _SafeCls_51.log("Missing loop asset for Snow War: " + _SafeStr_6318 + _loc7_);
               }
               _loc7_--;
            }
         }
         update();
         _SafeStr_4902 = new Timer(param5);
         _SafeStr_4902.addEventListener("timer",onTimer);
         _SafeStr_4902.start();
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_4902.removeEventListener("timer",onTimer);
            _SafeStr_4902.stop();
            _SafeStr_4902 = null;
            if(_SafeStr_4860 && _SafeStr_4860.bitmap)
            {
               _SafeStr_4860.bitmap.fillRect(_SafeStr_4860.bitmap.rect,0);
               _SafeStr_4860.invalidate();
            }
            _SafeStr_4860 = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         update();
      }
      
      private function update() : void
      {
         _currentFrame = ++_currentFrame % _SafeStr_5360;
         if(!_SafeStr_4860.bitmap)
         {
            _SafeStr_4860.bitmap = new BitmapData(_SafeStr_4860.width,_SafeStr_4860.height);
         }
         _SafeStr_4860.bitmap.fillRect(_SafeStr_4860.bitmap.rect,0);
         var _loc2_:BitmapData = _frames[_currentFrame];
         var _loc1_:Point = new Point((_SafeStr_4860.width - _loc2_.width) / 2,(_SafeStr_4860.height - _loc2_.height) / 2);
         _SafeStr_4860.bitmap.copyPixels(_loc2_,_loc2_.rect,_loc1_);
         _SafeStr_4860.invalidate();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4860 = "_-r1m"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_5360 = "_-lb"
 * @identifier _SafeStr_6318 = "_-U1P"
 */
