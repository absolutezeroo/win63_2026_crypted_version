package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3216 implements IMessageParser
   {
      
      private var _SafeStr_7567:Array;
      
      private var _SafeStr_8149:int;
      
      public function _SafeCls_3216()
      {
         super();
      }
      
      public function get itemIds() : Array
      {
         return _SafeStr_7567;
      }
      
      public function get pickerId() : int
      {
         return _SafeStr_8149;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7567 = [];
         _SafeStr_8149 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         if(param1 == null)
         {
            return false;
         }
         var _loc2_:int = param1.readInteger();
         _SafeStr_7567 = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            itemIds.push(param1.readInteger());
            _loc3_++;
         }
         _SafeStr_8149 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3216 = "_-6b"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_7567 = "_-q1f"
 * @identifier _SafeStr_8149 = "_-aS"
 */
