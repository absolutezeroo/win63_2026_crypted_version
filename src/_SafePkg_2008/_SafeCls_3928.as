package _SafePkg_2008
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3928 implements _SafeCls_47
   {
      
      public static const _SafeStr_11279:int = 1;
      
      public static const _SafeStr_10893:int = 2;
      
      public static const _SafeStr_10634:int = 4;
      
      private var _index:int;
      
      private var _SafeStr_9291:String;
      
      private var _SafeStr_10077:String;
      
      private var _SafeStr_8911:Boolean;
      
      private var _SafeStr_9409:String;
      
      private var _SafeStr_6712:String;
      
      private var _SafeStr_9459:int;
      
      private var _SafeStr_8154:int;
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_8499:String;
      
      private var _SafeStr_4586:_SafeCls_2172;
      
      private var _open:Boolean;
      
      private var _disposed:Boolean;
      
      public function _SafeCls_3928(param1:IMessageDataWrapper)
      {
         super();
         _index = param1.readInteger();
         _SafeStr_9291 = param1.readString();
         _SafeStr_10077 = param1.readString();
         _SafeStr_8911 = param1.readInteger() == 1;
         _SafeStr_9409 = param1.readString();
         _SafeStr_6712 = param1.readString();
         _SafeStr_9459 = param1.readInteger();
         _SafeStr_8154 = param1.readInteger();
         _SafeStr_4778 = param1.readInteger();
         if(_SafeStr_4778 == 1)
         {
            _SafeStr_8499 = param1.readString();
         }
         else if(_SafeStr_4778 == 2)
         {
            _SafeStr_4586 = new _SafeCls_2172(param1);
         }
         else
         {
            _open = param1.readBoolean();
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(this._SafeStr_4586 != null)
         {
            this._SafeStr_4586.dispose();
            this._SafeStr_4586 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function get popupCaption() : String
      {
         return _SafeStr_9291;
      }
      
      public function get popupDesc() : String
      {
         return _SafeStr_10077;
      }
      
      public function get showDetails() : Boolean
      {
         return _SafeStr_8911;
      }
      
      public function get picText() : String
      {
         return _SafeStr_9409;
      }
      
      public function get picRef() : String
      {
         return _SafeStr_6712;
      }
      
      public function get folderId() : int
      {
         return _SafeStr_9459;
      }
      
      public function get tag() : String
      {
         return _SafeStr_8499;
      }
      
      public function get userCount() : int
      {
         return _SafeStr_8154;
      }
      
      public function get guestRoomData() : _SafeCls_2172
      {
         return _SafeStr_4586;
      }
      
      public function get open() : Boolean
      {
         return _open;
      }
      
      public function toggleOpen() : void
      {
         _open = !_open;
      }
      
      public function get maxUsers() : int
      {
         if(this.type == 1)
         {
            return 0;
         }
         if(this.type == 2)
         {
            return this._SafeStr_4586.maxUserCount;
         }
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_3928 = "_-J2b"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_4586 = "_-mP"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_6712 = "_-N1R"
 * @identifier _SafeStr_8154 = "_-91V"
 * @identifier _SafeStr_8499 = "_-r3"
 * @identifier _SafeStr_8911 = "_-q8"
 * @identifier _SafeStr_9291 = "_-tN"
 * @identifier _SafeStr_9409 = "_-X1h"
 * @identifier _SafeStr_9459 = "_-sO"
 * @identifier _SafeStr_10077 = "_-Zt"
 * @identifier _SafeStr_10634 = "_-V0"
 * @identifier _SafeStr_10893 = "_-52E"
 * @identifier _SafeStr_11279 = "_-T2K"
 */
