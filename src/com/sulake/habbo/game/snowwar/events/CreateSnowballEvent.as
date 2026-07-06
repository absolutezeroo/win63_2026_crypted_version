package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.arena._SafeCls_2603;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowBallGameObject;
   
   public class CreateSnowballEvent extends _SafeCls_2596
   {
      
      private var _snowBallGameObject:SnowBallGameObject;
      
      private var _SafeStr_6248:HumanGameObject;
      
      private var _SafeStr_5951:int;
      
      private var _SafeStr_6068:int;
      
      private var _SafeStr_4807:int;
      
      public function CreateSnowballEvent(param1:int, param2:HumanGameObject, param3:int, param4:int, param5:int)
      {
         super();
         this._snowBallGameObject = new SnowBallGameObject(param1);
         this._SafeStr_6248 = param2;
         this._SafeStr_5951 = param3;
         this._SafeStr_6068 = param4;
         this._SafeStr_4807 = param5;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _snowBallGameObject = null;
         _SafeStr_6248 = null;
      }
      
      public function set snowBallGameObject(param1:SnowBallGameObject) : void
      {
         this._snowBallGameObject = param1;
      }
      
      override public function apply(param1:_SafeCls_2603) : void
      {
         param1.addGameObject(_snowBallGameObject.gameObjectId,_snowBallGameObject);
         _snowBallGameObject.isActive = true;
         var _loc2_:int = _SafeStr_6248.currentLocation.x;
         var _loc3_:int = _SafeStr_6248.currentLocation.y;
         _snowBallGameObject.initialize(_loc2_,_loc3_,3000,_SafeStr_4807,_SafeStr_5951,_SafeStr_6068,_SafeStr_6248);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2596 = "_-NO"
 * @identifier _SafeCls_2603 = "_-32R"
 * @identifier _SafeStr_4807 = "_-L1x"
 * @identifier _SafeStr_5951 = "_-B1f"
 * @identifier _SafeStr_6068 = "_-12J"
 * @identifier _SafeStr_6248 = "_-zn"
 */
