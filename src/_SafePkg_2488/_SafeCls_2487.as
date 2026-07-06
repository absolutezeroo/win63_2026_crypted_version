package _SafePkg_2488
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2487 implements IMessageParser
   {
      
      private var _SafeStr_5971:int = 0;
      
      private var _SafeStr_9904:Boolean = false;
      
      public function _SafeCls_2487()
      {
         super();
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get sleeping() : Boolean
      {
         return _SafeStr_9904;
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
         _SafeStr_9904 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2487 = "_-Jl"
 * @identifier _SafePkg_2488 = "_-L2y"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_9904 = "_-Zf"
 */
