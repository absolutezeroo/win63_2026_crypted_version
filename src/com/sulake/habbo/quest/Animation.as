package com.sulake.habbo.quest
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components._SafeCls_2133;
   import flash.display.BitmapData;
   
   public class Animation implements _SafeCls_47
   {
      
      private var _SafeStr_4644:_SafeCls_2133;
      
      private var _SafeStr_6367:int;
      
      private var _SafeStr_6466:Boolean;
      
      private var _sprites:Array = [];
      
      public function Animation(param1:_SafeCls_2133)
      {
         super();
         _SafeStr_4644 = param1;
         _SafeStr_4644.visible = false;
         if(param1.bitmap == null)
         {
            param1.bitmap = new BitmapData(param1.width,param1.height,true,0);
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_4644 = null;
         if(_sprites)
         {
            for each(var _loc1_ in _sprites)
            {
               _loc1_.dispose();
            }
            _sprites = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4644 == null;
      }
      
      public function addObject(param1:AnimationObject) : void
      {
         _sprites.push(param1);
      }
      
      public function stop() : void
      {
         _SafeStr_6466 = false;
         _SafeStr_4644.visible = false;
      }
      
      public function restart() : void
      {
         _SafeStr_6367 = 0;
         _SafeStr_6466 = true;
         for each(var _loc1_ in _sprites)
         {
            _loc1_.onAnimationStart();
         }
         draw();
         _SafeStr_4644.visible = true;
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_6466)
         {
            _SafeStr_6367 += param1;
            draw();
         }
      }
      
      private function draw() : void
      {
         var _loc1_:Boolean = false;
         var _loc3_:BitmapData = null;
         _SafeStr_4644.bitmap.fillRect(_SafeStr_4644.bitmap.rect,0);
         if(_SafeStr_6466)
         {
            _loc1_ = false;
            for each(var _loc2_ in _sprites)
            {
               if(!_loc2_.isFinished(_SafeStr_6367))
               {
                  _loc1_ = true;
                  _loc3_ = _loc2_.getBitmap(_SafeStr_6367);
                  if(_loc3_ != null)
                  {
                     _SafeStr_4644.bitmap.copyPixels(_loc3_,_loc3_.rect,_loc2_.getPosition(_SafeStr_6367));
                  }
               }
            }
         }
         _SafeStr_4644.invalidate();
         _SafeStr_6466 = _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4644 = "_-G1K"
 * @identifier _SafeStr_6367 = "_-51B"
 * @identifier _SafeStr_6466 = "_-j18"
 */
