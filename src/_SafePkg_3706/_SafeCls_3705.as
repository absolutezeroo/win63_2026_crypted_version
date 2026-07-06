package _SafePkg_3706
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_3705 implements IMessageParser
   {
      
      public static const _SafeStr_8683:int = 0;
      
      public static const _SafeStr_10912:int = 1;
      
      public static const _SafeStr_11571:int = 2;
      
      private var _SafeStr_6204:int;
      
      public function _SafeCls_3705()
      {
         super();
      }
      
      public function get resultCode() : int
      {
         return _SafeStr_6204;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6204 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6204 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3705 = "_-Ko"
 * @identifier _SafePkg_3706 = "_-L2z"
 * @identifier _SafeStr_6204 = "_-XO"
 * @identifier _SafeStr_8683 = "_-t1w"
 * @identifier _SafeStr_10912 = "_-G2j"
 * @identifier _SafeStr_11571 = "_-Tw"
 */
