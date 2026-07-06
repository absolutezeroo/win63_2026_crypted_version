package _SafePkg_3525
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3524 implements IMessageParser
   {
      
      public static const _SafeStr_8683:int = 0;
      
      public static const _SafeStr_11737:int = 1;
      
      public static const _SafeStr_10676:int = 2;
      
      public static const _SafeStr_10599:int = 3;
      
      public static const _SafeStr_11277:int = 4;
      
      public static const _SafeStr_10796:int = 5;
      
      private var _stuffId:int;
      
      private var _SafeStr_5699:int;
      
      public function _SafeCls_3524()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _stuffId = 0;
         _SafeStr_5699 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _stuffId = param1.readInteger();
         _SafeStr_5699 = param1.readShort();
         return true;
      }
      
      public function get stuffId() : int
      {
         return _stuffId;
      }
      
      public function get result() : int
      {
         return _SafeStr_5699;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3524 = "_-c1W"
 * @identifier _SafePkg_3525 = "_-GI"
 * @identifier _SafeStr_5699 = "_-52C"
 * @identifier _SafeStr_8683 = "_-t1w"
 * @identifier _SafeStr_10599 = "_-R3"
 * @identifier _SafeStr_10676 = "_-At"
 * @identifier _SafeStr_10796 = "_-Z1u"
 * @identifier _SafeStr_11277 = "_-U2F"
 * @identifier _SafeStr_11737 = "_-P1w"
 */
