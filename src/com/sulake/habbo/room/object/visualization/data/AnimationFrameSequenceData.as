package com.sulake.habbo.room.object.visualization.data
{
   public class AnimationFrameSequenceData
   {
      
      private var _frames:Array = [];
      
      private var _frameIndexes:Array = [];
      
      private var _SafeStr_7299:Array = [];
      
      private var _SafeStr_8541:Boolean = false;
      
      private var _SafeStr_7674:int = 1;
      
      public function AnimationFrameSequenceData(param1:int, param2:Boolean)
      {
         super();
         if(param1 < 1)
         {
            param1 = 1;
         }
         _SafeStr_7674 = param1;
         _SafeStr_8541 = param2;
      }
      
      public function get isRandom() : Boolean
      {
         return _SafeStr_8541;
      }
      
      public function get frameCount() : int
      {
         return _frameIndexes.length * _SafeStr_7674;
      }
      
      public function dispose() : void
      {
         _frames = [];
      }
      
      public function initialize() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 1;
         var _loc2_:int = -1;
         _loc3_ = _frameIndexes.length - 1;
         while(_loc3_ >= 0)
         {
            if(_frameIndexes[_loc3_] == _loc2_)
            {
               _loc1_++;
            }
            else
            {
               _loc2_ = int(_frameIndexes[_loc3_]);
               _loc1_ = 1;
            }
            _SafeStr_7299[_loc3_] = _loc1_;
            _loc3_--;
         }
      }
      
      public function addFrame(param1:int, param2:int, param3:int, param4:int, param5:int, param6:_SafeCls_2976) : void
      {
         var _loc8_:AnimationFrameData = null;
         var _loc7_:int = 1;
         if(_frames.length > 0)
         {
            _loc8_ = _frames[_frames.length - 1];
            if(_loc8_.id == param1 && !_loc8_.hasDirectionalOffsets() && _loc8_.x == param2 && _loc8_.y == param3 && _loc8_.randomX == param4 && param4 == 0 && _loc8_.randomY == param5 && param5 == 0)
            {
               _loc7_ += _loc8_.repeats;
               _frames.pop();
            }
         }
         var _loc9_:AnimationFrameData = null;
         if(param6 == null)
         {
            _loc9_ = new AnimationFrameData(param1,param2,param3,param4,param5,_loc7_);
         }
         else
         {
            _loc9_ = new AnimationFrameDirectionalData(param1,param2,param3,param4,param5,param6,_loc7_);
         }
         _frames.push(_loc9_);
         _frameIndexes.push(_frames.length - 1);
         _SafeStr_7299.push(1);
      }
      
      public function getFrame(param1:int) : AnimationFrameData
      {
         if(_frames.length == 0 || param1 < 0 || param1 >= frameCount)
         {
            return null;
         }
         param1 = int(_frameIndexes[param1 % _frameIndexes.length]);
         return _frames[param1] as AnimationFrameData;
      }
      
      public function getFrameIndex(param1:int) : int
      {
         if(param1 < 0 || param1 >= frameCount)
         {
            return -1;
         }
         if(_SafeStr_8541)
         {
            param1 = Math.random() * _frameIndexes.length;
            if(param1 == _frameIndexes.length)
            {
               param1--;
            }
         }
         return param1;
      }
      
      public function getRepeats(param1:int) : int
      {
         if(param1 < 0 || param1 >= frameCount)
         {
            return 0;
         }
         return _SafeStr_7299[param1 % _SafeStr_7299.length];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2976 = "_-Q2J"
 * @identifier _SafeStr_7299 = "_-32x"
 * @identifier _SafeStr_7674 = "_-d15"
 * @identifier _SafeStr_8541 = "_-w1V"
 */
