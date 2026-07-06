package _SafePkg_2514
{
   import _SafePkg_2405._SafeCls_3243;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3289 implements IMessageParser
   {
      
      protected var _SafeStr_7123:Vector.<_SafeCls_3243>;
      
      public function _SafeCls_3289()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7123 = new Vector.<_SafeCls_3243>(0);
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7123.push(new _SafeCls_3243(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7123 = null;
         return true;
      }
      
      public function getFurni() : Vector.<_SafeCls_3243>
      {
         return _SafeStr_7123;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3243 = "_-91p"
 * @identifier _SafeCls_3289 = "_-F2d"
 * @identifier _SafePkg_2405 = "_-Mm"
 * @identifier _SafePkg_2514 = "_-zO"
 * @identifier _SafeStr_7123 = "_-Fp"
 */
