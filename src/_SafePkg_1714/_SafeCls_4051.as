package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4051 implements IMessageParser
   {
      
      private var _SafeStr_6648:Boolean;
      
      private var _SafeStr_8356:String;
      
      private var _SafeStr_10084:String;
      
      private var _SafeStr_9718:int;
      
      public function _SafeCls_4051()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6648 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8356 = param1.readString();
         if(_SafeStr_8356 != "")
         {
            _SafeStr_6648 = true;
         }
         _SafeStr_10084 = param1.readString();
         _SafeStr_9718 = param1.readInteger();
         return true;
      }
      
      public function get available() : Boolean
      {
         return _SafeStr_6648;
      }
      
      public function get pricePointUrl() : String
      {
         return _SafeStr_8356;
      }
      
      public function get market() : String
      {
         return _SafeStr_10084;
      }
      
      public function get lengthInDays() : int
      {
         return _SafeStr_9718;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4051 = "_-V2e"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_6648 = "_-22P"
 * @identifier _SafeStr_8356 = "_-UC"
 * @identifier _SafeStr_9718 = "_-mZ"
 * @identifier _SafeStr_10084 = "_-Kj"
 */
