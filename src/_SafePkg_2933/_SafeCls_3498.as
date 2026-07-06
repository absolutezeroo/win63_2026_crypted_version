package _SafePkg_2933
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3498 implements IMessageParser
   {
      
      private var _SafeStr_6985:Vector.<int>;
      
      public function _SafeCls_3498()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6985 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_6985 = new Vector.<int>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6985.push(param1.readInteger());
            _loc3_ += 1;
         }
         return true;
      }
      
      public function get chatStyleIds() : Vector.<int>
      {
         return _SafeStr_6985;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3498 = "_-J19"
 * @identifier _SafePkg_2933 = "_-L1G"
 * @identifier _SafeStr_6985 = "_-u1d"
 */
