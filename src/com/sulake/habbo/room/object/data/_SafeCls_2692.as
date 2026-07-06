package com.sulake.habbo.room.object.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.IRoomObjectModelController;
   
   public class _SafeCls_2692 extends _SafeCls_1944 implements IStuffData
   {
      
      public static const FORMAT_KEY:int = 3;
      
      private static const INTERNAL_STATE_KEY:String = "s";
      
      private static const INTERNAL_RESULT_KEY:String = "r";
      
      private var _SafeStr_4597:String = "";
      
      private var _SafeStr_5699:int;
      
      public function _SafeCls_2692()
      {
         super();
      }
      
      override public function initializeFromIncomingMessage(param1:IMessageDataWrapper) : void
      {
         _SafeStr_4597 = param1.readString();
         _SafeStr_5699 = param1.readInteger();
         super.initializeFromIncomingMessage(param1);
      }
      
      override public function writeRoomObjectModel(param1:IRoomObjectModelController) : void
      {
         super.writeRoomObjectModel(param1);
         param1.setNumber("furniture_data_format",3);
         var _loc2_:_SafeCls_481 = new _SafeCls_481();
         _loc2_.add("s",_SafeStr_4597);
         _loc2_.add("r",_SafeStr_5699.toString());
         param1.setStringToStringMap("furniture_data",_loc2_);
      }
      
      override public function initializeFromRoomObjectModel(param1:IRoomObjectModel) : void
      {
         super.initializeFromRoomObjectModel(param1);
         var _loc2_:_SafeCls_481 = param1.getStringToStringMap("furniture_data");
         _SafeStr_4597 = _loc2_.getValue("s");
         _SafeStr_5699 = _loc2_.getValue("r");
      }
      
      override public function getLegacyString() : String
      {
         return _SafeStr_4597;
      }
      
      public function setString(param1:String) : void
      {
         _SafeStr_4597 = param1;
      }
      
      public function get result() : int
      {
         return _SafeStr_5699;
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
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1944 = "_-nk"
 * @identifier _SafeCls_2692 = "_-Ry"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_5699 = "_-52C"
 */
