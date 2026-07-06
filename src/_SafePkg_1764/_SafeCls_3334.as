package _SafePkg_1764
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3334
   {
      
      private var _SafeStr_7521:int;
      
      private var _avatarName:String;
      
      private var _SafeStr_10183:String;
      
      private var _SafeStr_10285:Boolean;
      
      private var _SafeStr_10221:Boolean;
      
      private var _SafeStr_10176:int;
      
      private var _SafeStr_6551:String;
      
      private var _SafeStr_10418:String;
      
      private var _realName:String;
      
      public function _SafeCls_3334(param1:IMessageDataWrapper)
      {
         super();
         this._SafeStr_7521 = param1.readInteger();
         this._avatarName = param1.readString();
         this._SafeStr_10183 = param1.readString();
         this._SafeStr_10285 = param1.readBoolean();
         this._SafeStr_10221 = param1.readBoolean();
         param1.readString();
         this._SafeStr_10176 = param1.readInteger();
         this._SafeStr_6551 = param1.readString();
         this._realName = param1.readString();
      }
      
      public function get avatarId() : int
      {
         return this._SafeStr_7521;
      }
      
      public function get avatarName() : String
      {
         return this._avatarName;
      }
      
      public function get avatarMotto() : String
      {
         return this._SafeStr_10183;
      }
      
      public function get isAvatarOnline() : Boolean
      {
         return this._SafeStr_10285;
      }
      
      public function get canFollow() : Boolean
      {
         return this._SafeStr_10221;
      }
      
      public function get avatarGender() : int
      {
         return this._SafeStr_10176;
      }
      
      public function get avatarFigure() : String
      {
         return this._SafeStr_6551;
      }
      
      public function get lastOnlineDate() : String
      {
         return this._SafeStr_10418;
      }
      
      public function get realName() : String
      {
         return this._realName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3334 = "_-z14"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_6551 = "_-728"
 * @identifier _SafeStr_7521 = "_-x1q"
 * @identifier _SafeStr_10176 = "_-51s"
 * @identifier _SafeStr_10183 = "_-ZH"
 * @identifier _SafeStr_10221 = "_-616"
 * @identifier _SafeStr_10285 = "_-Ro"
 * @identifier _SafeStr_10418 = "_-K1e"
 */
