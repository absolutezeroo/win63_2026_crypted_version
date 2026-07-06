package com.sulake.habbo.room.object.visualization.avatar.additions
{
   import com.sulake.habbo.room.object.visualization.avatar.AvatarVisualization;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   
   public class ExpressionAddition implements IExpressionAddition
   {
      
      protected var _SafeStr_4872:int;
      
      protected var _SafeStr_4736:AvatarVisualization;
      
      private var _SafeStr_4778:int = -1;
      
      public function ExpressionAddition(param1:int, param2:int, param3:AvatarVisualization)
      {
         super();
         _SafeStr_4778 = param2;
         _SafeStr_4872 = param1;
         _SafeStr_4736 = param3;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4736 == null;
      }
      
      public function dispose() : void
      {
         _SafeStr_4736 = null;
      }
      
      public function update(param1:IRoomObjectSprite, param2:Number) : void
      {
      }
      
      public function animate(param1:IRoomObjectSprite) : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4736 = "_-v7"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 */
