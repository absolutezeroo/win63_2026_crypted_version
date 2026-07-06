package _SafePkg_2452
{
   import _SafePkg_1710._SafeCls_2961;
   import _SafePkg_1710._SafeCls_1709;
   import _SafePkg_1710._SafeCls_1961;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3719 implements IMessageParser
   {
      
      private var _SafeStr_4664:_SafeCls_1961;
      
      public function _SafeCls_3719()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_4664 = new _SafeCls_1961();
         _SafeStr_4664.roomId = param1.readInteger();
         _SafeStr_4664.name = param1.readString();
         _SafeStr_4664.description = param1.readString();
         _SafeStr_4664.doorMode = param1.readInteger();
         _SafeStr_4664.categoryId = param1.readInteger();
         _SafeStr_4664.maximumVisitors = param1.readInteger();
         _SafeStr_4664.maximumVisitorsLimit = param1.readInteger();
         _SafeStr_4664.tags = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_4664.tags.push(param1.readString());
            _loc3_++;
         }
         _SafeStr_4664.tradeMode = param1.readInteger();
         _SafeStr_4664.allowPets = param1.readInteger() == 1;
         _SafeStr_4664.allowFoodConsume = param1.readInteger() == 1;
         _SafeStr_4664.allowWalkThrough = param1.readInteger() == 1;
         _SafeStr_4664.hideWalls = param1.readInteger() == 1;
         _SafeStr_4664.wallThickness = param1.readInteger();
         _SafeStr_4664.floorThickness = param1.readInteger();
         _SafeStr_4664.chatSettings = _SafeCls_1709.fromFloodSensitivity(param1.readInteger());
         _SafeStr_4664.leaveOnDoorTileEnabled = param1.readBoolean();
         _SafeStr_4664.idleSleepEnabled = param1.readBoolean();
         _SafeStr_4664.idleSleepTimeoutSeconds = param1.readInteger();
         _SafeStr_4664.idleAutokickEnabled = param1.readBoolean();
         _SafeStr_4664.idleAutokickTimeoutSeconds = param1.readInteger();
         _SafeStr_4664.muteAllPets = param1.readBoolean();
         _SafeStr_4664.roomModerationSettings = new _SafeCls_2961(param1);
         _SafeStr_4664.hiddenByBc = param1.readBoolean();
         return true;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4664 = null;
         return true;
      }
      
      public function get data() : _SafeCls_1961
      {
         return _SafeStr_4664;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1709 = "_-eF"
 * @identifier _SafeCls_1961 = "_-t1K"
 * @identifier _SafeCls_2961 = "_-X1F"
 * @identifier _SafeCls_3719 = "_-1i"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafeStr_4664 = "_-XF"
 */
