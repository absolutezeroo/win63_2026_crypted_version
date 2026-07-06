package _SafePkg_2064
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3614 implements IMessageParser
   {
      
      private var _limit:int;
      
      private var _SafeStr_8612:Array;
      
      public function _SafeCls_3614()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8612 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         this._limit = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8612.push(param1.readInteger());
            _loc3_++;
         }
         return true;
      }
      
      public function get limit() : int
      {
         return _limit;
      }
      
      public function get favouriteRoomIds() : Array
      {
         return _SafeStr_8612;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3614 = "_-4B"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_8612 = "_-dz"
 */
