package _SafePkg_1714
{
   import _SafePkg_1716._SafeCls_2179;
   import _SafePkg_1716._SafeCls_3860;
   import _SafePkg_1716._SafeCls_1923;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1747 implements IMessageParser
   {
      
      private var _SafeStr_7494:int;
      
      private var _SafeStr_4780:String;
      
      private var _layoutCode:String;
      
      private var _localization:_SafeCls_3860;
      
      private var _offers:Vector.<_SafeCls_1923>;
      
      private var _offerId:int;
      
      private var _SafeStr_8108:Boolean;
      
      private var _frontPageItems:Vector.<_SafeCls_2179>;
      
      public function _SafeCls_1747()
      {
         super();
      }
      
      public function get pageId() : int
      {
         return _SafeStr_7494;
      }
      
      public function get catalogType() : String
      {
         return _SafeStr_4780;
      }
      
      public function get layoutCode() : String
      {
         return _layoutCode;
      }
      
      public function get localization() : _SafeCls_3860
      {
         return _localization;
      }
      
      public function get offers() : Vector.<_SafeCls_1923>
      {
         return _offers;
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get acceptSeasonCurrencyAsCredits() : Boolean
      {
         return _SafeStr_8108;
      }
      
      public function get frontPageItems() : Vector.<_SafeCls_2179>
      {
         return _frontPageItems;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7494 = -1;
         _SafeStr_4780 = "";
         _layoutCode = "";
         _localization = null;
         _offers = new Vector.<_SafeCls_1923>(0);
         _offerId = -1;
         _SafeStr_8108 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7494 = param1.readInteger();
         _SafeStr_4780 = param1.readString();
         _layoutCode = param1.readString();
         _localization = new _SafeCls_3860(param1);
         _offers = new Vector.<_SafeCls_1923>(0);
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _offers.push(new _SafeCls_1923(param1));
            _loc3_++;
         }
         _offerId = param1.readInteger();
         _SafeStr_8108 = param1.readBoolean();
         if(param1.bytesAvailable)
         {
            _frontPageItems = new Vector.<_SafeCls_2179>(0);
            _loc2_ = param1.readInteger();
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _frontPageItems.push(new _SafeCls_2179(param1));
               _loc3_++;
            }
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1747 = "_-3F"
 * @identifier _SafeCls_1923 = "_-pQ"
 * @identifier _SafeCls_2179 = "_-1l"
 * @identifier _SafeCls_3860 = "_-G2A"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4780 = "_-eT"
 * @identifier _SafeStr_7494 = "_-N2s"
 * @identifier _SafeStr_8108 = "_-a1W"
 */
