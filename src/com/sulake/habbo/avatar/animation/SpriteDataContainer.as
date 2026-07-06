package com.sulake.habbo.avatar.animation
{
   public class SpriteDataContainer implements ISpriteDataContainer
   {
      
      private var _SafeStr_6725:_SafeCls_2872;
      
      private var _SafeStr_4872:String;
      
      private var _SafeStr_8779:int;
      
      private var _SafeStr_9506:String;
      
      private var _SafeStr_9074:Boolean;
      
      private var _SafeStr_10046:Boolean;
      
      private var _SafeStr_8067:Array;
      
      private var _SafeStr_7977:Array;
      
      private var _SafeStr_8198:Array;
      
      public function SpriteDataContainer(param1:_SafeCls_2872, param2:XML)
      {
         var _loc4_:int = 0;
         super();
         _SafeStr_6725 = param1;
         _SafeStr_4872 = String(param2.@id);
         _SafeStr_8779 = parseInt(param2.@ink);
         _SafeStr_9506 = String(param2.@member);
         _SafeStr_10046 = Boolean(parseInt(param2.@staticY));
         _SafeStr_9074 = Boolean(parseInt(param2.@directions));
         _SafeStr_8067 = [];
         _SafeStr_7977 = [];
         _SafeStr_8198 = [];
         for each(var _loc3_ in param2.direction)
         {
            _loc4_ = parseInt(_loc3_.@id);
            _SafeStr_8067[_loc4_] = parseInt(_loc3_.@dx);
            _SafeStr_7977[_loc4_] = parseInt(_loc3_.@dy);
            _SafeStr_8198[_loc4_] = parseInt(_loc3_.@dz);
         }
      }
      
      public function getDirectionOffsetX(param1:int) : int
      {
         if(param1 < _SafeStr_8067.length)
         {
            return _SafeStr_8067[param1];
         }
         return 0;
      }
      
      public function getDirectionOffsetY(param1:int) : int
      {
         if(param1 < _SafeStr_7977.length)
         {
            return _SafeStr_7977[param1];
         }
         return 0;
      }
      
      public function getDirectionOffsetZ(param1:int) : int
      {
         if(param1 < _SafeStr_8198.length)
         {
            return _SafeStr_8198[param1];
         }
         return 0;
      }
      
      public function get animation() : _SafeCls_2872
      {
         return _SafeStr_6725;
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get ink() : int
      {
         return _SafeStr_8779;
      }
      
      public function get member() : String
      {
         return _SafeStr_9506;
      }
      
      public function get hasDirections() : Boolean
      {
         return _SafeStr_9074;
      }
      
      public function get hasStaticY() : Boolean
      {
         return _SafeStr_10046;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2872 = "_-48"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6725 = "_-T2m"
 * @identifier _SafeStr_7977 = "_-E2o"
 * @identifier _SafeStr_8067 = "_-qR"
 * @identifier _SafeStr_8198 = "_-W2n"
 * @identifier _SafeStr_8779 = "_-B26"
 * @identifier _SafeStr_9074 = "_-ok"
 * @identifier _SafeStr_9506 = "_-x4"
 * @identifier _SafeStr_10046 = "_-d1q"
 */
