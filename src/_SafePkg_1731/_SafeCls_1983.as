package _SafePkg_1731
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1983
   {
      
      private static const _SafeStr_11033:int = 0;
      
      private static const _SafeStr_10565:int = 1;
      
      private static const _SafeStr_11138:int = 2;
      
      private static const _SafeStr_10618:int = 3;
      
      private static const _SafeStr_11269:int = 4;
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_5971:int;
      
      private var _userName:String;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_9398:String;
      
      public function _SafeCls_1983(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4778 = param1.readInteger();
         _SafeStr_5971 = param1.readInteger();
         _userName = param1.readString();
         _SafeStr_5551 = param1.readString();
         _SafeStr_9398 = param1.readString();
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get admin() : Boolean
      {
         return _SafeStr_4778 == 1;
      }
      
      public function get owner() : Boolean
      {
         return _SafeStr_4778 == 0;
      }
      
      public function get member() : Boolean
      {
         return _SafeStr_4778 != 3;
      }
      
      public function get blocked() : Boolean
      {
         return _SafeStr_4778 == 4;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get memberSince() : String
      {
         return _SafeStr_9398;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1983 = "_-q1F"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_9398 = "_-e1K"
 * @identifier _SafeStr_10565 = "_-t1O"
 * @identifier _SafeStr_10618 = "_-VF"
 * @identifier _SafeStr_11033 = "_-l12"
 * @identifier _SafeStr_11138 = "_-h1L"
 * @identifier _SafeStr_11269 = "_-I1t"
 */
