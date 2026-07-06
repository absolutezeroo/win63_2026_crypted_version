package _SafePkg_2514
{
   import _SafePkg_2405._SafeCls_3243;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2513 implements IMessageParser
   {
      
      protected var _SafeStr_7588:int;
      
      protected var _SafeStr_8178:int;
      
      private var _SafeStr_6183:_SafeCls_481;
      
      public function _SafeCls_2513()
      {
         super();
      }
      
      public function get totalFragments() : int
      {
         return _SafeStr_7588;
      }
      
      public function get fragmentNo() : int
      {
         return _SafeStr_8178;
      }
      
      public function get furniFragment() : _SafeCls_481
      {
         return _SafeStr_6183;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_3243 = null;
         _SafeStr_7588 = param1.readInteger();
         _SafeStr_8178 = param1.readInteger();
         _SafeStr_6183 = new _SafeCls_481();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new _SafeCls_3243(param1);
            _SafeStr_6183.add(_loc4_.itemId,_loc4_);
            _loc3_++;
         }
         return true;
      }
      
      public function flush() : Boolean
      {
         if(_SafeStr_6183)
         {
            _SafeStr_6183.dispose();
            _SafeStr_6183 = null;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2513 = "_-P2u"
 * @identifier _SafeCls_3243 = "_-91p"
 * @identifier _SafePkg_2405 = "_-Mm"
 * @identifier _SafePkg_2514 = "_-zO"
 * @identifier _SafeStr_6183 = "_-V29"
 * @identifier _SafeStr_7588 = "_-t2"
 * @identifier _SafeStr_8178 = "_-I2v"
 */
