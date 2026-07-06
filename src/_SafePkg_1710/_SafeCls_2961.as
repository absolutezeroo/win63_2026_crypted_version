package _SafePkg_1710
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2961
   {
      
      public static const _SafeStr_10945:int = 0;
      
      public static const _SafeStr_11436:int = 1;
      
      public static const _SafeStr_11477:int = 2;
      
      public static const _SafeStr_11227:int = 4;
      
      public static const _SafeStr_11274:int = 5;
      
      private var _SafeStr_9577:int;
      
      private var _SafeStr_9967:int;
      
      private var _SafeStr_8819:int;
      
      public function _SafeCls_2961(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9577 = param1.readInteger();
         _SafeStr_9967 = param1.readInteger();
         _SafeStr_8819 = param1.readInteger();
      }
      
      public function get whoCanMute() : int
      {
         return _SafeStr_9577;
      }
      
      public function get whoCanKick() : int
      {
         return _SafeStr_9967;
      }
      
      public function get whoCanBan() : int
      {
         return _SafeStr_8819;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2961 = "_-X1F"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafeStr_8819 = "_-A2a"
 * @identifier _SafeStr_9577 = "_-d1N"
 * @identifier _SafeStr_9967 = "_-51m"
 * @identifier _SafeStr_10945 = "_-M2i"
 * @identifier _SafeStr_11227 = "_-31X"
 * @identifier _SafeStr_11274 = "_-F2v"
 * @identifier _SafeStr_11436 = "_-jo"
 * @identifier _SafeStr_11477 = "_-Y1f"
 */
