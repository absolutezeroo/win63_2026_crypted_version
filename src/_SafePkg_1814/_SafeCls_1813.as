package _SafePkg_1814
{
   import _SafePkg_1845._SafeCls_2567;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1813 implements IMessageParser
   {
      
      private var _liftedRooms:Vector.<_SafeCls_2567>;
      
      public function _SafeCls_1813()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _liftedRooms = new Vector.<_SafeCls_2567>();
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _liftedRooms.push(new _SafeCls_2567(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get liftedRooms() : Vector.<_SafeCls_2567>
      {
         return _liftedRooms;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1813 = "_-jw"
 * @identifier _SafeCls_2567 = "_-11N"
 * @identifier _SafePkg_1814 = "_-N2n"
 * @identifier _SafePkg_1845 = "_-72i"
 */
