package com.sulake.habbo.room.object.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.IRoomObjectModelController;
   
   public class _SafeCls_1945 extends _SafeCls_1944 implements IStuffData
   {
      
      public static const FORMAT_KEY:int = 0;
      
      private var _SafeStr_4556:String = "";
      
      public function _SafeCls_1945()
      {
         super();
      }
      
      override public function initializeFromIncomingMessage(param1:IMessageDataWrapper) : void
      {
         _SafeStr_4556 = param1.readString();
         super.initializeFromIncomingMessage(param1);
      }
      
      override public function initializeFromRoomObjectModel(param1:IRoomObjectModel) : void
      {
         super.initializeFromRoomObjectModel(param1);
         _SafeStr_4556 = param1.getString("furniture_data");
      }
      
      override public function writeRoomObjectModel(param1:IRoomObjectModelController) : void
      {
         super.writeRoomObjectModel(param1);
         param1.setNumber("furniture_data_format",0);
         param1.setString("furniture_data",_SafeStr_4556);
      }
      
      override public function getLegacyString() : String
      {
         return _SafeStr_4556;
      }
      
      public function setString(param1:String) : void
      {
         _SafeStr_4556 = param1;
      }
      
      override public function compare(param1:IStuffData) : Boolean
      {
         return _SafeStr_4556 == param1.getLegacyString();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1944 = "_-nk"
 * @identifier _SafeCls_1945 = "_-r6"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
