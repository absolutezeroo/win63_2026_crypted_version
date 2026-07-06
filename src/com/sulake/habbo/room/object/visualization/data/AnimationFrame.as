package com.sulake.habbo.room.object.visualization.data
{
   public class AnimationFrame
   {
      
      public static const FRAME_REPEAT_FOREVER:int = -1;
      
      public static const _SafeStr_11313:int = -1;
      
      private static const POOL_SIZE_LIMIT:int = 6000;
      
      private static const _SafeStr_7347:Array = [];
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_4555:int = 0;
      
      private var _SafeStr_4557:int = 0;
      
      private var _SafeStr_7854:int = 1;
      
      private var _SafeStr_7299:int = 1;
      
      private var _SafeStr_8635:int = 1;
      
      private var _SafeStr_10178:int = -1;
      
      private var _SafeStr_10224:int = 0;
      
      private var _isLastFrame:Boolean = false;
      
      private var _SafeStr_8459:Boolean = false;
      
      public function AnimationFrame()
      {
         super();
      }
      
      public static function allocate(param1:int, param2:int, param3:int, param4:int, param5:int, param6:Boolean, param7:int = -1, param8:int = 0) : AnimationFrame
      {
         var _loc9_:AnimationFrame = _SafeStr_7347.length > 0 ? _SafeStr_7347.pop() : new AnimationFrame();
         _loc9_._SafeStr_8459 = false;
         _loc9_._SafeStr_4872 = param1;
         _loc9_._SafeStr_4555 = param2;
         _loc9_._SafeStr_4557 = param3;
         _loc9_._isLastFrame = param6;
         if(param4 < 1)
         {
            param4 = 1;
         }
         _loc9_._SafeStr_7854 = param4;
         if(param5 < 0)
         {
            param5 = -1;
         }
         _loc9_._SafeStr_7299 = param5;
         _loc9_._SafeStr_8635 = param5;
         if(param7 >= 0)
         {
            _loc9_._SafeStr_10178 = param7;
            _loc9_._SafeStr_10224 = param8;
         }
         return _loc9_;
      }
      
      public function get id() : int
      {
         if(_SafeStr_4872 >= 0)
         {
            return _SafeStr_4872;
         }
         return -_SafeStr_4872 * Math.random();
      }
      
      public function get x() : int
      {
         return _SafeStr_4555;
      }
      
      public function get y() : int
      {
         return _SafeStr_4557;
      }
      
      public function get repeats() : int
      {
         return _SafeStr_7854;
      }
      
      public function get frameRepeats() : int
      {
         return _SafeStr_7299;
      }
      
      public function get isLastFrame() : Boolean
      {
         return _isLastFrame;
      }
      
      public function get remainingFrameRepeats() : int
      {
         if(_SafeStr_7299 < 0)
         {
            return -1;
         }
         return _SafeStr_8635;
      }
      
      public function set remainingFrameRepeats(param1:int) : void
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(_SafeStr_7299 > 0 && param1 > _SafeStr_7299)
         {
            param1 = _SafeStr_7299;
         }
         _SafeStr_8635 = param1;
      }
      
      public function get activeSequence() : int
      {
         return _SafeStr_10178;
      }
      
      public function get activeSequenceOffset() : int
      {
         return _SafeStr_10224;
      }
      
      public function recycle() : void
      {
         if(!_SafeStr_8459)
         {
            _SafeStr_8459 = true;
            if(_SafeStr_7347.length < 6000)
            {
               _SafeStr_7347.push(this);
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7299 = "_-32x"
 * @identifier _SafeStr_7347 = "_-c1s"
 * @identifier _SafeStr_7854 = "_-jm"
 * @identifier _SafeStr_8459 = "_-11W"
 * @identifier _SafeStr_8635 = "_-W2m"
 * @identifier _SafeStr_10178 = "_-4f"
 * @identifier _SafeStr_10224 = "_-k1A"
 * @identifier _SafeStr_11313 = "_-A1t"
 */
