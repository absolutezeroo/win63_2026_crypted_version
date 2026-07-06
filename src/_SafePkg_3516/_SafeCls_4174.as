package _SafePkg_3516
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4174 implements IMessageParser
   {
      
      private var _SafeStr_8315:Boolean;
      
      private var _count:int;
      
      public function _SafeCls_4174()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _count = param1.readInteger();
         _SafeStr_8315 = param1.readBoolean();
         return true;
      }
      
      public function flush() : Boolean
      {
         _count = 0;
         _SafeStr_8315 = false;
         return true;
      }
      
      public function get count() : int
      {
         return _count;
      }
      
      public function get recipeComplete() : Boolean
      {
         return _SafeStr_8315;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4174 = "_-N2N"
 * @identifier _SafePkg_3516 = "_-019"
 * @identifier _SafeStr_8315 = "_-y7"
 */
