package _SafePkg_2452
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3788 implements IMessageParser
   {
      
      private var _SafeStr_6722:int;
      
      private var _SafeStr_5971:int;
      
      public function _SafeCls_3788()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6722 = 0;
         _SafeStr_5971 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6722 = param1.readInteger();
         _SafeStr_5971 = param1.readInteger();
         return true;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3788 = "_-Ym"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_6722 = "_-eY"
 */
