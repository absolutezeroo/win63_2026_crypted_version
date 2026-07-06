package _SafePkg_4040
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4491
   {
      
      private var _name:String;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_4645:String;
      
      private var _SafeStr_9490:int;
      
      private var _SafeStr_5404:int;
      
      public function _SafeCls_4491(param1:IMessageDataWrapper)
      {
         super();
         _name = param1.readString();
         _SafeStr_5551 = param1.readString();
         _SafeStr_4645 = param1.readString();
         _SafeStr_9490 = param1.readInteger();
         _SafeStr_5404 = param1.readInteger();
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function get rank() : int
      {
         return _SafeStr_9490;
      }
      
      public function get score() : int
      {
         return _SafeStr_5404;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4491 = "_-zb"
 * @identifier _SafePkg_4040 = "_-U1m"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_5404 = "_-vv"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_9490 = "_-D1Q"
 */
