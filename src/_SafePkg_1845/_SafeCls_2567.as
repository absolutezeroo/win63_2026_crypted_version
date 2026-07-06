package _SafePkg_1845
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2567
   {
      
      private var _flatId:int;
      
      private var _SafeStr_10141:int;
      
      private var _SafeStr_4582:String;
      
      private var _caption:String;
      
      public function _SafeCls_2567(param1:IMessageDataWrapper)
      {
         super();
         _flatId = param1.readInteger();
         _SafeStr_10141 = param1.readInteger();
         _SafeStr_4582 = param1.readString();
         _caption = param1.readString();
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get areaId() : int
      {
         return _SafeStr_10141;
      }
      
      public function get image() : String
      {
         return _SafeStr_4582;
      }
      
      public function get caption() : String
      {
         return _caption;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2567 = "_-11N"
 * @identifier _SafePkg_1845 = "_-72i"
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_10141 = "_-p1s"
 */
