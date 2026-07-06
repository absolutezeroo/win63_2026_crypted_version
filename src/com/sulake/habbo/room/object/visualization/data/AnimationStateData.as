package com.sulake.habbo.room.object.visualization.data
{
   public class AnimationStateData
   {
      
      private var _SafeStr_8706:int = -1;
      
      private var _SafeStr_9113:int = 0;
      
      private var _SafeStr_6791:Boolean = false;
      
      private var _SafeStr_4927:int = 0;
      
      private var _frames:Array = [];
      
      private var _SafeStr_6001:Array = [];
      
      private var _SafeStr_5916:Array = [];
      
      private var _SafeStr_5696:int = 0;
      
      public function AnimationStateData()
      {
         super();
      }
      
      public function get animationOver() : Boolean
      {
         return _SafeStr_6791;
      }
      
      public function set animationOver(param1:Boolean) : void
      {
         _SafeStr_6791 = param1;
      }
      
      public function get frameCounter() : int
      {
         return _SafeStr_4927;
      }
      
      public function set frameCounter(param1:int) : void
      {
         _SafeStr_4927 = param1;
      }
      
      public function get animationId() : int
      {
         return _SafeStr_8706;
      }
      
      public function set animationId(param1:int) : void
      {
         if(param1 != _SafeStr_8706)
         {
            _SafeStr_8706 = param1;
            resetAnimationFrames(false);
         }
      }
      
      public function get animationAfterTransitionId() : int
      {
         return _SafeStr_9113;
      }
      
      public function set animationAfterTransitionId(param1:int) : void
      {
         _SafeStr_9113 = param1;
      }
      
      public function dispose() : void
      {
         recycleFrames();
         _frames = null;
         _SafeStr_6001 = null;
         _SafeStr_5916 = null;
      }
      
      public function setLayerCount(param1:int) : void
      {
         _SafeStr_5696 = param1;
         resetAnimationFrames();
      }
      
      public function resetAnimationFrames(param1:Boolean = true) : void
      {
         var _loc2_:int = 0;
         var _loc3_:AnimationFrame = null;
         if(param1 || _frames == null)
         {
            recycleFrames();
            _frames = [];
         }
         _SafeStr_6001 = [];
         _SafeStr_5916 = [];
         _SafeStr_6791 = false;
         _SafeStr_4927 = 0;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_5696)
         {
            if(param1 || _frames.length <= _loc2_)
            {
               _frames[_loc2_] = null;
            }
            else
            {
               _loc3_ = _frames[_loc2_];
               if(_loc3_ != null)
               {
                  _loc3_.recycle();
                  _frames[_loc2_] = AnimationFrame.allocate(_loc3_.id,_loc3_.x,_loc3_.y,_loc3_.repeats,0,_loc3_.isLastFrame);
               }
            }
            _SafeStr_6001[_loc2_] = false;
            _SafeStr_5916[_loc2_] = false;
            _loc2_++;
         }
      }
      
      private function recycleFrames() : void
      {
         if(_frames != null)
         {
            for each(var _loc1_ in _frames)
            {
               if(_loc1_ != null)
               {
                  _loc1_.recycle();
               }
            }
         }
      }
      
      public function getFrame(param1:int) : AnimationFrame
      {
         if(param1 >= 0 && param1 < _SafeStr_5696)
         {
            return _frames[param1];
         }
         return null;
      }
      
      public function setFrame(param1:int, param2:AnimationFrame) : void
      {
         var _loc3_:AnimationFrame = null;
         if(param1 >= 0 && param1 < _SafeStr_5696)
         {
            _loc3_ = _frames[param1];
            if(_loc3_ != null)
            {
               _loc3_.recycle();
            }
            _frames[param1] = param2;
         }
      }
      
      public function getAnimationPlayed(param1:int) : Boolean
      {
         if(param1 >= 0 && param1 < _SafeStr_5696)
         {
            return _SafeStr_5916[param1];
         }
         return true;
      }
      
      public function setAnimationPlayed(param1:int, param2:Boolean) : void
      {
         if(param1 >= 0 && param1 < _SafeStr_5696)
         {
            _SafeStr_5916[param1] = param2;
         }
      }
      
      public function getLastFramePlayed(param1:int) : Boolean
      {
         if(param1 >= 0 && param1 < _SafeStr_5696)
         {
            return _SafeStr_6001[param1];
         }
         return true;
      }
      
      public function setLastFramePlayed(param1:int, param2:Boolean) : void
      {
         if(param1 >= 0 && param1 < _SafeStr_5696)
         {
            _SafeStr_6001[param1] = param2;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4927 = "_-A1T"
 * @identifier _SafeStr_5696 = "_-c1x"
 * @identifier _SafeStr_5916 = "_-H3"
 * @identifier _SafeStr_6001 = "_-DB"
 * @identifier _SafeStr_6791 = "_-022"
 * @identifier _SafeStr_8706 = "_-g1V"
 * @identifier _SafeStr_9113 = "_-M2I"
 */
