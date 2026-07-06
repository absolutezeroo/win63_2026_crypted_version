package _SafePkg_2008
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4304 implements _SafeCls_47
   {
      
      private var _code:String;
      
      private var _SafeStr_9496:String;
      
      private var _SafeStr_6775:_SafeCls_2172;
      
      private var _rooms:Array;
      
      private var _open:Boolean;
      
      private var _SafeStr_9834:Boolean;
      
      private var _disposed:Boolean;
      
      public function _SafeCls_4304(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         _rooms = [];
         super();
         _code = param1.readString();
         _SafeStr_9496 = param1.readString();
         var _loc2_:int = param1.readInteger();
         _SafeStr_6775 = new _SafeCls_2172(param1);
         _loc3_ = 1;
         while(_loc3_ < _loc2_)
         {
            _rooms.push(new _SafeCls_2172(param1));
            _loc3_++;
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_6775)
         {
            _SafeStr_6775.dispose();
            _SafeStr_6775 = null;
         }
         for each(var _loc1_ in rooms)
         {
            _loc1_.dispose();
         }
         _rooms = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get code() : String
      {
         return _code;
      }
      
      public function get leaderFigure() : String
      {
         return _SafeStr_9496;
      }
      
      public function get rooms() : Array
      {
         return _rooms;
      }
      
      public function get open() : Boolean
      {
         return _open;
      }
      
      public function set open(param1:Boolean) : void
      {
         _open = param1;
      }
      
      public function toggleOpen() : void
      {
         _open = !_open;
      }
      
      public function get bestRoom() : _SafeCls_2172
      {
         return _SafeStr_6775;
      }
      
      public function get figurePending() : Boolean
      {
         return _SafeStr_9834;
      }
      
      public function set figurePending(param1:Boolean) : void
      {
         _SafeStr_9834 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_4304 = "_-x13"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_6775 = "_-91D"
 * @identifier _SafeStr_9496 = "_-P2I"
 * @identifier _SafeStr_9834 = "_-92C"
 */
