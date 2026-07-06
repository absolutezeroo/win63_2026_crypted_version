package com.sulake.habbo.friendbar.view.utils
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components._SafeCls_2133;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class Icon implements _SafeCls_47
   {
      
      protected static const ALIGN_LEFT:int = 0;
      
      protected static const ALIGN_CENTER:int = 1;
      
      protected static const ALIGN_RIGHT:int = 2;
      
      protected static const MASK_HORIZONTAL:int = 3;
      
      protected static const ALIGN_TOP:int = 4;
      
      protected static const ALIGN_MIDDLE:int = 8;
      
      protected static const ALIGN_BOTTOM:int = 18;
      
      protected static const MASK_VERTICAL:int = 18;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_6948:Boolean = false;
      
      protected var _SafeStr_4582:BitmapDataAsset;
      
      protected var _SafeStr_4644:_SafeCls_2133;
      
      private var _SafeStr_8317:uint = 9;
      
      protected var _SafeStr_4902:Timer;
      
      protected var _frame:int = 0;
      
      private var _point:Point = new Point();
      
      protected var _SafeStr_6228:Boolean = false;
      
      protected var _hover:Boolean = false;
      
      public function Icon()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get disabled() : Boolean
      {
         return _SafeStr_6948;
      }
      
      protected function set image(param1:BitmapDataAsset) : void
      {
         _SafeStr_4582 = param1;
         redraw();
      }
      
      protected function get image() : BitmapDataAsset
      {
         return _SafeStr_4582;
      }
      
      protected function set canvas(param1:_SafeCls_2133) : void
      {
         _SafeStr_4644 = param1;
         redraw();
      }
      
      protected function get canvas() : _SafeCls_2133
      {
         return _SafeStr_4644;
      }
      
      protected function set alignment(param1:uint) : void
      {
         _SafeStr_8317 = param1;
         redraw();
      }
      
      protected function get alignment() : uint
      {
         return _SafeStr_8317;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            toggleTimer(false,0);
            image = null;
            canvas = null;
            _disposed = true;
         }
      }
      
      public function notify(param1:Boolean) : void
      {
         _SafeStr_6228 = param1;
         if(_SafeStr_6228 && _SafeStr_6948)
         {
            enable(true);
         }
      }
      
      public function hover(param1:Boolean) : void
      {
         _hover = param1;
      }
      
      public function enable(param1:Boolean) : void
      {
         _SafeStr_6948 = !param1;
      }
      
      protected function redraw() : void
      {
         var _loc1_:BitmapData = null;
         if(_SafeStr_4644 && !_SafeStr_4644.disposed)
         {
            if(!_SafeStr_4644.bitmap)
            {
               _SafeStr_4644.bitmap = new BitmapData(_SafeStr_4644.width,_SafeStr_4644.height,true,0);
            }
            else
            {
               _SafeStr_4644.bitmap.fillRect(_SafeStr_4644.bitmap.rect,0);
            }
            if(_SafeStr_4582 && !_SafeStr_4582.disposed)
            {
               var _temp_3:* = _point;
               _point.y = 0;
               _temp_3.x = 0;
               _loc1_ = _SafeStr_4582.content as BitmapData;
               switch((_SafeStr_8317 & 3) - 1)
               {
                  case 0:
                     _point.x = _SafeStr_4644.bitmap.width / 2 - _loc1_.width / 2;
                     break;
                  case 1:
                     _point.x = _SafeStr_4644.bitmap.width - _loc1_.width;
               }
               switch((_SafeStr_8317 & 0x12) - 8)
               {
                  case 0:
                     _point.y = _SafeStr_4644.bitmap.height / 2 - _loc1_.height / 2;
                     break;
                  case 10:
                     _point.y = _SafeStr_4644.bitmap.height - _loc1_.height;
               }
               _SafeStr_4644.bitmap.copyPixels(_loc1_,_loc1_.rect,_point);
               _SafeStr_4644.invalidate();
            }
         }
      }
      
      protected function toggleTimer(param1:Boolean, param2:int) : void
      {
         if(param1)
         {
            if(!_SafeStr_4902)
            {
               _SafeStr_4902 = new Timer(param2,0);
               _SafeStr_4902.addEventListener("timer",onTimerEvent);
               _SafeStr_4902.start();
               onTimerEvent(null);
            }
            _SafeStr_4902.delay = param2;
         }
         else
         {
            _frame = 0;
            if(_SafeStr_4902)
            {
               _SafeStr_4902.reset();
               _SafeStr_4902.removeEventListener("timer",onTimerEvent);
               _SafeStr_4902 = null;
            }
         }
      }
      
      protected function onTimerEvent(param1:TimerEvent) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_4644 = "_-G1K"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_6228 = "_-E1C"
 * @identifier _SafeStr_6948 = "_-Si"
 * @identifier _SafeStr_8317 = "_-o1l"
 */
