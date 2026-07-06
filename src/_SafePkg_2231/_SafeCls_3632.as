package _SafePkg_2231
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3632 implements IMessageParser
   {
      
      private var _SafeStr_7538:int;
      
      private var _SafeStr_7899:int;
      
      private var _windowWidth:int;
      
      private var _SafeStr_7884:int;
      
      public function _SafeCls_3632()
      {
         super();
      }
      
      public function get windowX() : int
      {
         return _SafeStr_7538;
      }
      
      public function get windowY() : int
      {
         return _SafeStr_7899;
      }
      
      public function get windowWidth() : int
      {
         return _windowWidth;
      }
      
      public function get windowHeight() : int
      {
         return _SafeStr_7884;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7538 = 0;
         _SafeStr_7899 = 0;
         _windowWidth = 0;
         _SafeStr_7884 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7538 = param1.readInteger();
         _SafeStr_7899 = param1.readInteger();
         _windowWidth = param1.readInteger();
         _SafeStr_7884 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3632 = "_-D1q"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_7538 = "_-6K"
 * @identifier _SafeStr_7884 = "_-Cm"
 * @identifier _SafeStr_7899 = "_-Bl"
 */
