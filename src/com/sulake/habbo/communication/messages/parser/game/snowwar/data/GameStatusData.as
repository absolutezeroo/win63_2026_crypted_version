package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import _SafePkg_4149.SnowWarGameEventData;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.utils._SafeCls_481;
   
   public class GameStatusData
   {
      
      private var _SafeStr_4958:int;
      
      private var _SafeStr_9327:int;
      
      private var _SafeStr_8637:_SafeCls_481;
      
      public function GameStatusData(param1:IMessageDataWrapper)
      {
         super();
         parse(param1);
      }
      
      public function get turn() : int
      {
         return _SafeStr_4958;
      }
      
      public function get checksum() : int
      {
         return _SafeStr_9327;
      }
      
      public function get events() : _SafeCls_481
      {
         return _SafeStr_8637;
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:Array = null;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:SnowWarGameEventData = null;
         _SafeStr_4958 = param1.readInteger();
         _SafeStr_9327 = param1.readInteger();
         _SafeStr_8637 = new _SafeCls_481();
         var _loc2_:int = param1.readInteger();
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc6_ = param1.readInteger();
            _loc8_ = [];
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc3_ = param1.readInteger();
               _loc4_ = SnowWarGameEventData.create(_loc3_);
               if(_loc4_)
               {
                  _loc4_.parse(param1);
                  _loc8_.push(_loc4_);
               }
               _loc7_++;
            }
            _SafeStr_8637.add(_loc5_,_loc8_);
            _loc5_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafePkg_4149 = "_-M1n"
 * @identifier _SafeStr_4958 = "_-e1r"
 * @identifier _SafeStr_8637 = "_-j1b"
 * @identifier _SafeStr_9327 = "_-M1Y"
 */
