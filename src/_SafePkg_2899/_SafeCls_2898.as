package _SafePkg_2899
{
   import _SafePkg_2389._SafeCls_2390;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2898 implements IMessageParser
   {
      
      private var _SafeStr_8713:Array;
      
      public function _SafeCls_2898()
      {
         super();
      }
      
      public function get songs() : Array
      {
         return _SafeStr_8713;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8713 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc9_:int = 0;
         var _loc4_:String = null;
         var _loc6_:String = null;
         var _loc2_:String = null;
         var _loc7_:int = 0;
         var _loc3_:String = null;
         var _loc8_:int = 0;
         var _loc10_:_SafeCls_2390 = null;
         var _loc5_:int = param1.readInteger();
         _loc8_ = 0;
         while(_loc8_ < _loc5_)
         {
            _loc9_ = param1.readInteger();
            _loc4_ = param1.readString();
            _loc6_ = param1.readString();
            _loc2_ = param1.readString();
            _loc7_ = param1.readInteger();
            _loc3_ = param1.readString();
            _loc10_ = new _SafeCls_2390(_loc9_,_loc7_,_loc6_,_loc3_,_loc2_);
            _SafeStr_8713.push(_loc10_);
            _loc8_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2390 = "_-Y2q"
 * @identifier _SafeCls_2898 = "_-y6"
 * @identifier _SafePkg_2389 = "_-92d"
 * @identifier _SafePkg_2899 = "_-S1B"
 * @identifier _SafeStr_8713 = "_-s1S"
 */
