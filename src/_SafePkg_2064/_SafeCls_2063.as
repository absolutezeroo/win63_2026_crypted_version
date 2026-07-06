package _SafePkg_2064
{
   import _SafePkg_2008._SafeCls_2172;
   import _SafePkg_1710._SafeCls_2961;
   import _SafePkg_1710._SafeCls_1709;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2063 implements IMessageParser, _SafeCls_47
   {
      
      private var _SafeStr_10215:Boolean;
      
      private var _SafeStr_10279:Boolean;
      
      private var _SafeStr_10204:Boolean;
      
      private var _SafeStr_4556:_SafeCls_2172;
      
      private var _SafeStr_10289:Boolean;
      
      private var _SafeStr_7435:_SafeCls_2961;
      
      private var _SafeStr_7705:_SafeCls_1709;
      
      private var _SafeStr_10282:Boolean;
      
      public function _SafeCls_2063()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._SafeStr_10215 = param1.readBoolean();
         this._SafeStr_4556 = new _SafeCls_2172(param1);
         this._SafeStr_10279 = param1.readBoolean();
         this._SafeStr_10204 = param1.readBoolean();
         this._SafeStr_10289 = param1.readBoolean();
         var _loc2_:Boolean = param1.readBoolean();
         this._SafeStr_7435 = new _SafeCls_2961(param1);
         this._SafeStr_4556.allInRoomMuted = _loc2_;
         this._SafeStr_4556.canMute = param1.readBoolean();
         this._SafeStr_7705 = _SafeCls_1709.fromFloodSensitivity(param1.readInteger());
         this._SafeStr_10282 = param1.readBoolean();
         return true;
      }
      
      public function dispose() : void
      {
         _SafeStr_7435 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_7435 == null;
      }
      
      public function get enterRoom() : Boolean
      {
         return _SafeStr_10215;
      }
      
      public function get data() : _SafeCls_2172
      {
         return _SafeStr_4556;
      }
      
      public function get roomForward() : Boolean
      {
         return _SafeStr_10279;
      }
      
      public function get staffPick() : Boolean
      {
         return _SafeStr_10204;
      }
      
      public function get isGroupMember() : Boolean
      {
         return _SafeStr_10289;
      }
      
      public function get roomModerationSettings() : _SafeCls_2961
      {
         return _SafeStr_7435;
      }
      
      public function get openingConnection() : Boolean
      {
         return _SafeStr_10282;
      }
      
      public function get chatSettings() : _SafeCls_1709
      {
         return _SafeStr_7705;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1709 = "_-eF"
 * @identifier _SafeCls_2063 = "_-S1a"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2961 = "_-X1F"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_7435 = "_-92X"
 * @identifier _SafeStr_7705 = "_-U2x"
 * @identifier _SafeStr_10204 = "_-Ln"
 * @identifier _SafeStr_10215 = "_-W29"
 * @identifier _SafeStr_10279 = "_-z1V"
 * @identifier _SafeStr_10282 = "_-yr"
 * @identifier _SafeStr_10289 = "_-u1N"
 */
