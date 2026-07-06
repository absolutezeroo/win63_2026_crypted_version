package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import _SafePkg_2184._SafeCls_4400;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.room.IStuffData;
   
   public class FuseObjectData
   {
      
      private var _name:String;
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4555:int;
      
      private var _SafeStr_4557:int;
      
      private var _SafeStr_10049:int;
      
      private var _SafeStr_9375:int;
      
      private var _SafeStr_4970:int;
      
      private var _SafeStr_4615:int;
      
      private var _SafeStr_9111:int;
      
      private var _SafeStr_9169:Boolean;
      
      private var _SafeStr_6565:IStuffData;
      
      public function FuseObjectData()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
         _name = param1.readString();
         _SafeStr_4872 = param1.readInteger();
         _SafeStr_4555 = param1.readInteger();
         _SafeStr_4557 = param1.readInteger();
         _SafeStr_10049 = param1.readInteger();
         _SafeStr_9375 = param1.readInteger();
         _SafeStr_4970 = param1.readInteger();
         _SafeStr_4615 = param1.readInteger();
         _SafeStr_9111 = param1.readInteger();
         _SafeStr_9169 = param1.readBoolean();
         _SafeStr_6565 = _SafeCls_4400.parseStuffData(param1);
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get x() : int
      {
         return _SafeStr_4555;
      }
      
      public function get y() : int
      {
         return _SafeStr_4557;
      }
      
      public function get xDimension() : int
      {
         return _SafeStr_10049;
      }
      
      public function get yDimension() : int
      {
         return _SafeStr_9375;
      }
      
      public function get height() : int
      {
         return _SafeStr_4970;
      }
      
      public function get direction() : int
      {
         return _SafeStr_4615;
      }
      
      public function get altitude() : int
      {
         return _SafeStr_9111;
      }
      
      public function get canStandOn() : Boolean
      {
         return _SafeStr_9169;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_6565;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4400 = "_-S25"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_6565 = "_-C1q"
 * @identifier _SafeStr_9111 = "_-E4"
 * @identifier _SafeStr_9169 = "_-aN"
 * @identifier _SafeStr_9375 = "_-Z1E"
 * @identifier _SafeStr_10049 = "_-de"
 */
