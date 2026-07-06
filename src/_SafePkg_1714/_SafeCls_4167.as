package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4167 implements IMessageParser
   {
      
      private var _pageName:String;
      
      private var _SafeStr_9463:int;
      
      private var _SafeStr_4582:String;
      
      public function _SafeCls_4167()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _pageName = param1.readString();
         _SafeStr_9463 = param1.readInteger();
         _SafeStr_4582 = param1.readString();
         return true;
      }
      
      public function get pageName() : String
      {
         return _pageName;
      }
      
      public function get secondsToExpiry() : int
      {
         return _SafeStr_9463;
      }
      
      public function get image() : String
      {
         return _SafeStr_4582;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4167 = "_-E1k"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_9463 = "_-b1N"
 */
