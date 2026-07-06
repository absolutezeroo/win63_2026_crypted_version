package com.sulake.habbo.room.object.data
{
   import _SafePkg_1971.JSONDecoder;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.IRoomObjectModelController;
   
   public class _SafeCls_1944 implements IStuffData
   {
      
      private var _SafeStr_7020:int;
      
      private var _uniqueSerialNumber:int = 0;
      
      private var _SafeStr_6355:int = 0;
      
      public function _SafeCls_1944()
      {
         super();
      }
      
      public function set flags(param1:int) : void
      {
         _SafeStr_7020 = param1;
      }
      
      public function initializeFromIncomingMessage(param1:IMessageDataWrapper) : void
      {
         if((_SafeStr_7020 & 0x0100) > 0)
         {
            _uniqueSerialNumber = param1.readInteger();
            _SafeStr_6355 = param1.readInteger();
         }
      }
      
      public function initializeFromRoomObjectModel(param1:IRoomObjectModel) : void
      {
         _uniqueSerialNumber = param1.getNumber("furniture_unique_serial_number");
         _SafeStr_6355 = param1.getNumber("furniture_unique_edition_size");
      }
      
      public function writeRoomObjectModel(param1:IRoomObjectModelController) : void
      {
         param1.setNumber("furniture_unique_serial_number",_uniqueSerialNumber);
         param1.setNumber("furniture_unique_edition_size",_SafeStr_6355);
      }
      
      public function get uniqueSerialNumber() : int
      {
         return _uniqueSerialNumber;
      }
      
      public function get uniqueSeriesSize() : int
      {
         return _SafeStr_6355;
      }
      
      public function set uniqueSerialNumber(param1:int) : void
      {
         _uniqueSerialNumber = param1;
      }
      
      public function set uniqueSeriesSize(param1:int) : void
      {
         _SafeStr_6355 = param1;
      }
      
      public function getLegacyString() : String
      {
         return "";
      }
      
      public function compare(param1:IStuffData) : Boolean
      {
         return false;
      }
      
      public function get rarityLevel() : int
      {
         return -1;
      }
      
      public function get contentsCount() : int
      {
         return 0;
      }
      
      public function get chestName() : String
      {
         return "";
      }
      
      public function get state() : int
      {
         var _loc1_:Number = Number(getLegacyString());
         return isNaN(_loc1_) ? -1 : int(_loc1_);
      }
      
      public function getJSONValue(param1:String) : String
      {
         var _loc2_:* = null;
         try
         {
            return new JSONDecoder(getLegacyString(),true).getValue()[param1];
         }
         catch(error:Error)
         {
         }
         return "";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1944 = "_-nk"
 * @identifier _SafePkg_1971 = "_-31o"
 * @identifier _SafeStr_6355 = "_-56"
 * @identifier _SafeStr_7020 = "_-E2G"
 */
