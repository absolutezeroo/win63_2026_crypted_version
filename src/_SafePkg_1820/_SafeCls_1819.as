package _SafePkg_1820
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1819 implements IMessageParser
   {
      
      private var _SafeStr_4872:int;
      
      private var _name:String;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_5898:String;
      
      private var _SafeStr_10301:String;
      
      private var _realName:String;
      
      private var _SafeStr_10194:Boolean;
      
      private var _SafeStr_10132:int;
      
      private var _SafeStr_5477:int;
      
      private var _SafeStr_5665:int;
      
      private var _SafeStr_10243:Boolean;
      
      private var _SafeStr_10228:String;
      
      private var _SafeStr_6478:Boolean;
      
      private var _accountSafetyLocked:Boolean = false;
      
      private var _SafeStr_9352:Boolean = false;
      
      private var _SafeStr_9177:String = "";
      
      private var _SafeStr_7464:int = 0;
      
      private var _SafeStr_8823:int = 3;
      
      public function _SafeCls_1819()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._SafeStr_4872 = param1.readInteger();
         this._name = param1.readString();
         this._SafeStr_5551 = param1.readString();
         this._SafeStr_5898 = param1.readString();
         this._SafeStr_10301 = param1.readString();
         this._realName = param1.readString();
         this._SafeStr_10194 = param1.readBoolean();
         this._SafeStr_10132 = param1.readInteger();
         this._SafeStr_5477 = param1.readInteger();
         this._SafeStr_5665 = param1.readInteger();
         this._SafeStr_10243 = param1.readBoolean();
         this._SafeStr_10228 = param1.readString();
         this._SafeStr_6478 = param1.readBoolean();
         this._accountSafetyLocked = param1.readBoolean();
         if(param1.bytesAvailable > 0)
         {
            _SafeStr_9352 = param1.readBoolean();
            _SafeStr_9177 = param1.readString();
         }
         if(param1.bytesAvailable > 0)
         {
            _SafeStr_7464 = param1.readInteger();
            _SafeStr_8823 = param1.readInteger();
         }
         return true;
      }
      
      public function get id() : int
      {
         return this._SafeStr_4872;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function get figure() : String
      {
         return this._SafeStr_5551;
      }
      
      public function get sex() : String
      {
         return this._SafeStr_5898;
      }
      
      public function get customData() : String
      {
         return this._SafeStr_10301;
      }
      
      public function get realName() : String
      {
         return this._realName;
      }
      
      public function get directMail() : Boolean
      {
         return this._SafeStr_10194;
      }
      
      public function get respectTotal() : int
      {
         return this._SafeStr_10132;
      }
      
      public function get respectLeft() : int
      {
         return this._SafeStr_5477;
      }
      
      public function get petRespectLeft() : int
      {
         return this._SafeStr_5665;
      }
      
      public function get streamPublishingAllowed() : Boolean
      {
         return this._SafeStr_10243;
      }
      
      public function get lastAccessDate() : String
      {
         return this._SafeStr_10228;
      }
      
      public function get nameChangeAllowed() : Boolean
      {
         return this._SafeStr_6478;
      }
      
      public function get accountSafetyLocked() : Boolean
      {
         return _accountSafetyLocked;
      }
      
      public function get accountTradeLocked() : Boolean
      {
         return _SafeStr_9352;
      }
      
      public function get nameColor() : String
      {
         return _SafeStr_9177;
      }
      
      public function get respectReplenishesLeft() : int
      {
         return _SafeStr_7464;
      }
      
      public function get maxRespectPerDay() : int
      {
         return _SafeStr_8823;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1819 = "_-5g"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5477 = "_-7B"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5665 = "_-a2E"
 * @identifier _SafeStr_5898 = "_-Cl"
 * @identifier _SafeStr_6478 = "_-Ok"
 * @identifier _SafeStr_7464 = "_-zq"
 * @identifier _SafeStr_8823 = "_-Q16"
 * @identifier _SafeStr_9177 = "_-G1k"
 * @identifier _SafeStr_9352 = "_-h1p"
 * @identifier _SafeStr_10132 = "_-C7"
 * @identifier _SafeStr_10194 = "_-Hm"
 * @identifier _SafeStr_10228 = "_-31L"
 * @identifier _SafeStr_10243 = "_-6k"
 * @identifier _SafeStr_10301 = "_-V1Q"
 */
