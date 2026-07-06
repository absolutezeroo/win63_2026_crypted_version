package _SafePkg_3212
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3211 implements IMessageParser
   {
      
      private var _flatId:int = 0;
      
      private var _SafeStr_6868:int = 0;
      
      public function _SafeCls_3211()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         this._flatId = param1.readInteger();
         this._SafeStr_6868 = param1.readInteger();
         return true;
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get roomControllerLevel() : int
      {
         return _SafeStr_6868;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3211 = "_-51k"
 * @identifier _SafePkg_3212 = "_-Uh"
 * @identifier _SafeStr_6868 = "_-914"
 */
