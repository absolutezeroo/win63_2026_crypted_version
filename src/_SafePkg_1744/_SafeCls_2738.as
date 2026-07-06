package _SafePkg_1744
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2738 implements IMessageParser
   {
      
      public static const _SafeStr_11146:int = 1;
      
      public static const _SafeStr_10480:int = 2;
      
      public static const _SafeStr_11212:int = 3;
      
      public static const _SafeStr_10800:int = 4;
      
      public static const _SafeStr_10758:int = 5;
      
      private var _SafeStr_7389:int = 0;
      
      private var _SafeStr_6705:String = "";
      
      public function _SafeCls_2738()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7389 = 0;
         _SafeStr_6705 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7389 = param1.readInteger();
         if(_SafeStr_7389 == 3)
         {
            _SafeStr_6705 = param1.readString();
         }
         else
         {
            _SafeStr_6705 = "";
         }
         return true;
      }
      
      public function get reason() : int
      {
         return _SafeStr_7389;
      }
      
      public function get parameter() : String
      {
         return _SafeStr_6705;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2738 = "_-T1L"
 * @identifier _SafePkg_1744 = "_-Z1R"
 * @identifier _SafeStr_6705 = "_-yx"
 * @identifier _SafeStr_7389 = "_-O2E"
 * @identifier _SafeStr_10480 = "_-L22"
 * @identifier _SafeStr_10758 = "_-z1y"
 * @identifier _SafeStr_10800 = "_-1N"
 * @identifier _SafeStr_11146 = "_-72f"
 * @identifier _SafeStr_11212 = "_-qp"
 */
