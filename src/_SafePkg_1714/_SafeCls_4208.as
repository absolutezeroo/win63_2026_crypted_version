package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4208 implements IMessageParser
   {
      
      private var _SafeStr_7801:int;
      
      private var _SafeStr_7494:int;
      
      private var _offerId:int;
      
      private var _SafeStr_4977:String;
      
      public function _SafeCls_4208()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7801 = -1;
         _SafeStr_7494 = -1;
         _offerId = -1;
         _SafeStr_4977 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7801 = param1.readInteger();
         _SafeStr_7494 = param1.readInteger();
         _offerId = param1.readInteger();
         _SafeStr_4977 = param1.readString();
         return true;
      }
      
      public function get appearsInSeconds() : int
      {
         return _SafeStr_7801;
      }
      
      public function get pageId() : int
      {
         return _SafeStr_7494;
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get productType() : String
      {
         return _SafeStr_4977;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4208 = "_-EH"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_4977 = "_-3U"
 * @identifier _SafeStr_7494 = "_-N2s"
 * @identifier _SafeStr_7801 = "_-V1d"
 */
