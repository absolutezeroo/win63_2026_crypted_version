package com.sulake.habbo.room.object.visualization.data
{
   public class AnimationFrameDirectionalData extends AnimationFrameData
   {
      
      private var _SafeStr_6835:_SafeCls_2976;
      
      public function AnimationFrameDirectionalData(param1:int, param2:int, param3:int, param4:int, param5:int, param6:_SafeCls_2976, param7:int)
      {
         super(param1,param2,param3,param4,param5,param7);
         _SafeStr_6835 = param6;
      }
      
      override public function hasDirectionalOffsets() : Boolean
      {
         return _SafeStr_6835 != null;
      }
      
      override public function getX(param1:int) : int
      {
         if(_SafeStr_6835 != null)
         {
            return _SafeStr_6835.getOffsetX(param1,super.getX(param1));
         }
         return super.getX(param1);
      }
      
      override public function getY(param1:int) : int
      {
         if(_SafeStr_6835 != null)
         {
            return _SafeStr_6835.getOffsetY(param1,super.getY(param1));
         }
         return super.getY(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2976 = "_-Q2J"
 * @identifier _SafeStr_6835 = "_-e1l"
 */
