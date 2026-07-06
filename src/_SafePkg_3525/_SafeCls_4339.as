package _SafePkg_3525
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4339 implements IMessageParser
   {
      
      private var _SafeStr_6634:String;
      
      private var _SafeStr_8344:String;
      
      private var _SafeStr_7873:String;
      
      public function _SafeCls_4339()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8344 = "";
         _SafeStr_7873 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6634 = param1.readString();
         _SafeStr_8344 = param1.readString();
         _SafeStr_7873 = param1.readString();
         return true;
      }
      
      public function get currentTokenId() : String
      {
         return _SafeStr_6634;
      }
      
      public function get fallbackFigureString() : String
      {
         return _SafeStr_8344;
      }
      
      public function get fallbackFigureGender() : String
      {
         return _SafeStr_7873;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4339 = "_-nW"
 * @identifier _SafePkg_3525 = "_-GI"
 * @identifier _SafeStr_6634 = "_-w1h"
 * @identifier _SafeStr_7873 = "_-72D"
 * @identifier _SafeStr_8344 = "_-KI"
 */
