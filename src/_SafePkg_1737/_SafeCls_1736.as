package _SafePkg_1737
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1736 implements IMessageParser
   {
      
      private var _boxColor:String;
      
      private var _keyColor:String;
      
      public function _SafeCls_1736()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _boxColor = null;
         _keyColor = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _boxColor = param1.readString();
         _keyColor = param1.readString();
         return true;
      }
      
      public function get boxColor() : String
      {
         return _boxColor;
      }
      
      public function get keyColor() : String
      {
         return _keyColor;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1736 = "_-P2d"
 * @identifier _SafePkg_1737 = "_-82O"
 */
