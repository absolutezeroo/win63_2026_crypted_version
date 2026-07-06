package com.sulake.habbo.room.object.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.room.*;
   import com.sulake.habbo.room.object.*;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.IRoomObjectModelController;
   
   public class MapStuffData extends _SafeCls_1944 implements IStuffData
   {
      
      public static const FORMAT_KEY:int = 1;
      
      private static const STATE_DEFAULT_KEY:String = "state";
      
      private static const _SafeStr_10476:String = "rarity";
      
      private var _SafeStr_4556:_SafeCls_481;
      
      public function MapStuffData(param1:_SafeCls_481 = null)
      {
         super();
         if(param1)
         {
            _SafeStr_4556 = param1;
         }
      }
      
      override public function initializeFromIncomingMessage(param1:IMessageDataWrapper) : void
      {
         var _loc3_:int = 0;
         var _loc5_:String = null;
         var _loc4_:String = null;
         _SafeStr_4556 = new _SafeCls_481();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc5_ = param1.readString();
            _loc4_ = param1.readString();
            _SafeStr_4556.add(_loc5_,_loc4_);
            _loc3_++;
         }
         super.initializeFromIncomingMessage(param1);
      }
      
      override public function initializeFromRoomObjectModel(param1:IRoomObjectModel) : void
      {
         super.initializeFromRoomObjectModel(param1);
         _SafeStr_4556 = param1.getStringToStringMap("furniture_data");
      }
      
      override public function writeRoomObjectModel(param1:IRoomObjectModelController) : void
      {
         super.writeRoomObjectModel(param1);
         param1.setNumber("furniture_data_format",1);
         param1.setStringToStringMap("furniture_data",_SafeStr_4556);
      }
      
      override public function getLegacyString() : String
      {
         if(_SafeStr_4556 && _SafeStr_4556.getValue("state") != null)
         {
            return _SafeStr_4556["state"];
         }
         return "";
      }
      
      public function getValue(param1:String) : String
      {
         if(_SafeStr_4556 == null)
         {
            return null;
         }
         return _SafeStr_4556[param1];
      }
      
      override public function compare(param1:IStuffData) : Boolean
      {
         return false;
      }
      
      override public function get rarityLevel() : int
      {
         var _loc1_:String = _SafeStr_4556["rarity"];
         if(_loc1_)
         {
            return int(_loc1_);
         }
         return -1;
      }
      
      override public function get contentsCount() : int
      {
         var _loc1_:String = _SafeStr_4556["contents_count"];
         if(_loc1_)
         {
            return int(_loc1_);
         }
         return 0;
      }
      
      override public function get chestName() : String
      {
         var _loc1_:String = _SafeStr_4556["chest_name"];
         if(_loc1_ != null)
         {
            return _loc1_;
         }
         return "";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1944 = "_-nk"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_10476 = "_-55"
 */
