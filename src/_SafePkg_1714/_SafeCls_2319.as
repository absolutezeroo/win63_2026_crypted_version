package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2319 implements IMessageParser
   {
      
      public static const _SafeStr_11421:int = 0;
      
      public static const _SafeStr_10716:int = 1;
      
      public static const _SafeStr_11281:int = 2;
      
      public static const _SafeStr_11084:int = 3;
      
      private var _className:String;
      
      private var _SafeStr_6204:int;
      
      public function _SafeCls_2319()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _className = null;
         _SafeStr_6204 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _className = param1.readString();
         _SafeStr_6204 = param1.readByte();
         return true;
      }
      
      public function get className() : String
      {
         return _className;
      }
      
      public function get resultCode() : int
      {
         return _SafeStr_6204;
      }
      
      public function get hasWon() : Boolean
      {
         return _SafeStr_6204 == 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2319 = "_-b12"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_6204 = "_-XO"
 * @identifier _SafeStr_10716 = "_-sc"
 * @identifier _SafeStr_11084 = "_-I1M"
 * @identifier _SafeStr_11281 = "_-T2f"
 * @identifier _SafeStr_11421 = "_-H7"
 */
