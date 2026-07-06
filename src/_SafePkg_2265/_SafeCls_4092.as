package _SafePkg_2265
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4092 implements IMessageParser
   {
      
      private var _SafeStr_5971:int;
      
      private var _SafeStr_8005:int;
      
      public function _SafeCls_4092()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5971 = NaN;
         _SafeStr_8005 = NaN;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5971 = param1.readInteger();
         _SafeStr_8005 = param1.readInteger();
         return true;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get playerGameObjectId() : int
      {
         return _SafeStr_8005;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4092 = "_-q1N"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_8005 = "_-Jh"
 */
