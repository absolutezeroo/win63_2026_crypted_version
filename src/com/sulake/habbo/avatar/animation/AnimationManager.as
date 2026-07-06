package com.sulake.habbo.avatar.animation
{
   import com.sulake.habbo.avatar.AvatarStructure;
   import flash.utils.Dictionary;
   
   public class AnimationManager implements _SafeCls_1805
   {
      
      private var _SafeStr_5127:Dictionary;
      
      public function AnimationManager()
      {
         super();
         _SafeStr_5127 = new Dictionary();
      }
      
      public function registerAnimation(param1:AvatarStructure, param2:XML) : Boolean
      {
         var _loc3_:String = String(param2.@name);
         _SafeStr_5127[_loc3_] = new Animation(param1,param2);
         return true;
      }
      
      public function getAnimation(param1:String) : _SafeCls_2872
      {
         return _SafeStr_5127[param1];
      }
      
      public function getLayerData(param1:String, param2:int, param3:String) : _SafeCls_2715
      {
         var _loc4_:Animation = _SafeStr_5127[param1] as Animation;
         if(_loc4_ != null)
         {
            return _loc4_.getLayerData(param2,param3);
         }
         return null;
      }
      
      public function get animations() : Dictionary
      {
         return _SafeStr_5127;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1805 = "_-XA"
 * @identifier _SafeCls_2715 = "_-gU"
 * @identifier _SafeCls_2872 = "_-48"
 * @identifier _SafeStr_5127 = "_-p2"
 */
