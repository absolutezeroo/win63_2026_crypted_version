package _SafePkg_1810
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2787 implements IMessageParser
   {
      
      private var _messages:Array;
      
      public function _SafeCls_2787()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _messages = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _messages.push(param1.readString());
            _loc3_++;
         }
         return true;
      }
      
      public function get messages() : Array
      {
         return _messages;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2787 = "_-c1V"
 * @identifier _SafePkg_1810 = "_-Rz"
 */
