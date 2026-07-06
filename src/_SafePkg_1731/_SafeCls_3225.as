package _SafePkg_1731
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3225
   {
      
      private var _SafeStr_5971:int;
      
      private var _userName:String;
      
      private var _figureString:String;
      
      private var _SafeStr_9490:int;
      
      private var _SafeStr_5404:int;
      
      public function _SafeCls_3225(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_5971 = param1.readInteger();
         _userName = param1.readString();
         _figureString = param1.readString();
         _SafeStr_9490 = param1.readInteger();
         _SafeStr_5404 = param1.readInteger();
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get figureString() : String
      {
         return _figureString;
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
 * @identifier _SafeCls_3225 = "_-zR"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_5404 = "_-vv"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_9490 = "_-D1Q"
 */
