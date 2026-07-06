package _SafePkg_4082
{
   import _SafePkg_1920._SafeCls_1919;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4475
   {
      
      public function _SafeCls_4475()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : _SafeCls_1919
      {
         var _loc2_:_SafeCls_1919 = new _SafeCls_1919();
         _loc2_.habbiconId = param1.readInteger();
         _loc2_.habbiconState = param1.readInteger();
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1919 = "_-I1q"
 * @identifier _SafeCls_4475 = "_-KL"
 * @identifier _SafePkg_1920 = "_-tm"
 * @identifier _SafePkg_4082 = "_-oy"
 */
