package _SafePkg_2488
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3361 implements IMessageParser
   {
      
      private var _SafeStr_5971:int = 0;
      
      private var _SafeStr_7207:int = 0;
      
      private var _SafeStr_9640:int = 0;
      
      public function _SafeCls_3361()
      {
         super();
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get effectId() : int
      {
         return _SafeStr_7207;
      }
      
      public function get delayMilliSeconds() : int
      {
         return _SafeStr_9640;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5971 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_5971 = param1.readInteger();
         _SafeStr_7207 = param1.readInteger();
         _SafeStr_9640 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3361 = "_-F1y"
 * @identifier _SafePkg_2488 = "_-L2y"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7207 = "_-S1O"
 * @identifier _SafeStr_9640 = "_-F1N"
 */
