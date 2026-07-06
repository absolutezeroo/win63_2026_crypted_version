package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3699 implements IMessageParser
   {
      
      private var _SafeStr_4689:int;
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_7684:String;
      
      private var _SafeStr_8295:String;
      
      public function _SafeCls_3699()
      {
         super();
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get confirmTitle() : String
      {
         return _SafeStr_7684;
      }
      
      public function get confirmBody() : String
      {
         return _SafeStr_8295;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4689 = 0;
         _SafeStr_4872 = 0;
         _SafeStr_8295 = null;
         _SafeStr_7684 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_4689 = param1.readInteger() == 1 ? 20 : 10;
         _SafeStr_4872 = param1.readInteger();
         _SafeStr_7684 = param1.readString();
         _SafeStr_8295 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3699 = "_-V2o"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7684 = "_-yP"
 * @identifier _SafeStr_8295 = "_-hR"
 */
