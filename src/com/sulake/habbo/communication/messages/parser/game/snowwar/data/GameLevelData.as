package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class GameLevelData
   {
      
      private var _width:int;
      
      private var _SafeStr_4970:int;
      
      private var _SafeStr_5612:String;
      
      private var _SafeStr_7665:Array = [];
      
      public function GameLevelData(param1:IMessageDataWrapper)
      {
         super();
         parse(param1);
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get height() : int
      {
         return _SafeStr_4970;
      }
      
      public function get heightMap() : String
      {
         return _SafeStr_5612;
      }
      
      public function get fuseObjects() : Array
      {
         return _SafeStr_7665;
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
         var _loc3_:int = 0;
         var _loc4_:FuseObjectData = null;
         _width = param1.readInteger();
         _SafeStr_4970 = param1.readInteger();
         _SafeStr_5612 = param1.readString();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new FuseObjectData();
            _loc4_.parse(param1);
            _SafeStr_7665.push(_loc4_);
            _loc3_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_5612 = "_-p0"
 * @identifier _SafeStr_7665 = "_-b13"
 */
