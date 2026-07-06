package _SafePkg_2554
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3802 implements IMessageParser
   {
      
      public static const _SafeStr_10410:int = 1;
      
      public static const _SafeStr_10326:int = 2;
      
      public static const _SafeStr_11209:int = 3;
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_8802:int;
      
      private var _SafeStr_9500:int;
      
      public function _SafeCls_3802()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4597 = param1.readInteger();
         _SafeStr_8802 = param1.readInteger();
         _SafeStr_9500 = param1.readInteger();
         return true;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function get ownPetId() : int
      {
         return _SafeStr_8802;
      }
      
      public function get otherPetId() : int
      {
         return _SafeStr_9500;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3802 = "_-F29"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_8802 = "_-p1g"
 * @identifier _SafeStr_9500 = "_-Yo"
 * @identifier _SafeStr_10326 = "_-62Q"
 * @identifier _SafeStr_10410 = "_-S2y"
 * @identifier _SafeStr_11209 = "_-I2P"
 */
