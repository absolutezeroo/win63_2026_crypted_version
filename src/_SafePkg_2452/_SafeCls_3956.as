package _SafePkg_2452
{
   import _SafePkg_1710._SafeCls_3393;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3956 implements IMessageParser
   {
      
      private var _flatId:int;
      
      private var _SafeStr_4556:_SafeCls_3393;
      
      public function _SafeCls_3956()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._flatId = param1.readInteger();
         this._SafeStr_4556 = new _SafeCls_3393(param1);
         return true;
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get data() : _SafeCls_3393
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3393 = "_-u1q"
 * @identifier _SafeCls_3956 = "_-vL"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
