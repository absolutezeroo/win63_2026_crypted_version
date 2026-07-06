package com.sulake.habbo.room.object.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.IRoomObjectModelController;
   
   public class _SafeCls_3629 extends _SafeCls_1944 implements IStuffData
   {
      
      public static const FORMAT_KEY:int = 5;
      
      private static const STATE_DEFAULT_INDEX:int = 0;
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_3629()
      {
         super();
      }
      
      override public function initializeFromIncomingMessage(param1:IMessageDataWrapper) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _SafeStr_4556 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = param1.readInteger();
            _SafeStr_4556.push(_loc4_);
            _loc3_++;
         }
         super.initializeFromIncomingMessage(param1);
      }
      
      override public function initializeFromRoomObjectModel(param1:IRoomObjectModel) : void
      {
         super.initializeFromRoomObjectModel(param1);
         _SafeStr_4556 = param1.getNumberArray("furniture_data");
      }
      
      override public function writeRoomObjectModel(param1:IRoomObjectModelController) : void
      {
         super.writeRoomObjectModel(param1);
         param1.setNumber("furniture_data_format",5);
         param1.setNumberArray("furniture_data",_SafeStr_4556);
      }
      
      override public function getLegacyString() : String
      {
         if(!_SafeStr_4556)
         {
            return "";
         }
         return _SafeStr_4556[0];
      }
      
      public function getValue(param1:int) : int
      {
         if(_SafeStr_4556 && param1 < _SafeStr_4556.length)
         {
            return _SafeStr_4556[param1];
         }
         return -1;
      }
      
      public function setArray(param1:Array) : void
      {
         _SafeStr_4556 = param1;
      }
      
      override public function compare(param1:IStuffData) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_3629 = param1 as _SafeCls_3629;
         if(!_loc2_)
         {
            return false;
         }
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_4556.length)
         {
            if(_loc3_ != 0)
            {
               if(_SafeStr_4556[_loc3_] != _loc2_.getValue(_loc3_))
               {
                  return false;
               }
            }
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1944 = "_-nk"
 * @identifier _SafeCls_3629 = "_-32T"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
