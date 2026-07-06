package _SafePkg_1755
{
   import _SafePkg_1764._SafeCls_1774;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1754 implements IMessageParser
   {
      
      protected var _SafeStr_7588:int;
      
      protected var _SafeStr_8178:int;
      
      private var _SafeStr_7043:Array;
      
      public function _SafeCls_1754()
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
      
      public function get friendFragment() : Array
      {
         return _SafeStr_7043;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7588 = param1.readInteger();
         _SafeStr_8178 = param1.readInteger();
         _SafeStr_7043 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this._SafeStr_7043.push(new _SafeCls_1774(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7043 = [];
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1754 = "_-6s"
 * @identifier _SafeCls_1774 = "_-Jd"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_7043 = "_-v1q"
 * @identifier _SafeStr_7588 = "_-t2"
 * @identifier _SafeStr_8178 = "_-I2v"
 */
