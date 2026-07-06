package com.sulake.habbo.room.object.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.IRoomObjectModelController;
   
   public class _SafeCls_3472 extends _SafeCls_1944 implements IStuffData
   {
      
      public static const FORMAT_KEY:int = 7;
      
      private static const INTERNAL_STATE_KEY:String = "furniture_crackable_state";
      
      private static const INTERNAL_HIT_KEY:String = "furniture_crackable_hits";
      
      private static const INTERNAL_TARGET_KEY:String = "furniture_crackable_target";
      
      private var _SafeStr_4597:String = "";
      
      private var _hits:int;
      
      private var _SafeStr_4743:int;
      
      public function _SafeCls_3472()
      {
         super();
      }
      
      override public function initializeFromIncomingMessage(param1:IMessageDataWrapper) : void
      {
         _SafeStr_4597 = param1.readString();
         _hits = param1.readInteger();
         _SafeStr_4743 = param1.readInteger();
         super.initializeFromIncomingMessage(param1);
      }
      
      override public function writeRoomObjectModel(param1:IRoomObjectModelController) : void
      {
         super.writeRoomObjectModel(param1);
         param1.setNumber("furniture_data_format",7);
         param1.setString("furniture_crackable_state",_SafeStr_4597);
         param1.setNumber("furniture_crackable_hits",_hits);
         param1.setNumber("furniture_crackable_target",_SafeStr_4743);
      }
      
      override public function initializeFromRoomObjectModel(param1:IRoomObjectModel) : void
      {
         super.initializeFromRoomObjectModel(param1);
         _SafeStr_4597 = param1.getString("furniture_crackable_state");
         _hits = param1.getNumber("furniture_crackable_hits");
         _SafeStr_4743 = param1.getNumber("furniture_crackable_target");
      }
      
      override public function getLegacyString() : String
      {
         return _SafeStr_4597;
      }
      
      public function setString(param1:String) : void
      {
         _SafeStr_4597 = param1;
      }
      
      public function get hits() : int
      {
         return _hits;
      }
      
      public function get target() : int
      {
         return _SafeStr_4743;
      }
      
      override public function compare(param1:IStuffData) : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1944 = "_-nk"
 * @identifier _SafeCls_3472 = "_-I2X"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4743 = "_-v1S"
 */
