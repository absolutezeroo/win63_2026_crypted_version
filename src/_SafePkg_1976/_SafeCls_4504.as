package _SafePkg_1976
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4504 implements _SafeCls_4503
   {
      
      private var _SafeStr_5971:int;
      
      private var _userName:String;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_9490:int;
      
      private var _SafeStr_9318:int;
      
      public function _SafeCls_4504(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_5971 = param1.readInteger();
         _userName = param1.readString();
         _SafeStr_5551 = param1.readString();
         _SafeStr_9490 = param1.readInteger();
         _SafeStr_9318 = param1.readInteger();
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get rank() : int
      {
         return _SafeStr_9490;
      }
      
      public function get currentScore() : int
      {
         return _SafeStr_9318;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4503 = "_-c1R"
 * @identifier _SafeCls_4504 = "_-52U"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_9318 = "_-81n"
 * @identifier _SafeStr_9490 = "_-D1Q"
 */
