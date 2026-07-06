package _SafePkg_2488
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3947 implements IMessageParser
   {
      
      private var _SafeStr_5971:int = 0;
      
      private var _SafeStr_7632:int = -1;
      
      public function _SafeCls_3947()
      {
         super();
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get expressionType() : int
      {
         return _SafeStr_7632;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5971 = 0;
         _SafeStr_7632 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_5971 = param1.readInteger();
         _SafeStr_7632 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3947 = "_-zf"
 * @identifier _SafePkg_2488 = "_-L2y"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7632 = "_-iE"
 */
