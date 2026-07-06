package _SafePkg_1992
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4106 implements _SafeCls_47
   {
      
      private var _flatId:int;
      
      private var _SafeStr_8154:int;
      
      private var _SafeStr_9868:Boolean;
      
      private var _SafeStr_5889:int;
      
      private var _ownerName:String;
      
      private var _SafeStr_4741:_SafeCls_1852;
      
      private var _disposed:Boolean;
      
      public function _SafeCls_4106(param1:IMessageDataWrapper)
      {
         super();
         _flatId = param1.readInteger();
         _SafeStr_8154 = param1.readInteger();
         _SafeStr_9868 = param1.readBoolean();
         _SafeStr_5889 = param1.readInteger();
         _ownerName = param1.readString();
         _SafeStr_4741 = new _SafeCls_1852(param1);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_4741 != null)
         {
            _SafeStr_4741.dispose();
            _SafeStr_4741 = null;
         }
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get userCount() : int
      {
         return _SafeStr_8154;
      }
      
      public function get ownerInRoom() : Boolean
      {
         return _SafeStr_9868;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_5889;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function get room() : _SafeCls_1852
      {
         return _SafeStr_4741;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1852 = "_-k1n"
 * @identifier _SafeCls_4106 = "_-O2f"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafeStr_4741 = "_-O1a"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_8154 = "_-91V"
 * @identifier _SafeStr_9868 = "_-Yv"
 */
