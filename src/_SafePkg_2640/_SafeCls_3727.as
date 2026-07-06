package _SafePkg_2640
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3727 implements IMessageParser
   {
      
      private static var _SafeStr_9264:int = 1;
      
      private var _SafeStr_4697:WiredTransactionSuccessContents;
      
      public function _SafeCls_3727()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4697 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = _SafeStr_9264++;
         _SafeStr_4697 = new WiredTransactionSuccessContents(_loc2_,param1);
         return true;
      }
      
      public function get contents() : WiredTransactionSuccessContents
      {
         return _SafeStr_4697;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3727 = "_-A28"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafeStr_4697 = "_-P1x"
 * @identifier _SafeStr_9264 = "_-52o"
 */
