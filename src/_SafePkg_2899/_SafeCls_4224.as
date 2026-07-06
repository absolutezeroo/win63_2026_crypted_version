package _SafePkg_2899
{
   import _SafePkg_2389._SafeCls_2388;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4224 implements IMessageParser
   {
      
      private var _SafeStr_8103:int;
      
      private var _SafeStr_8730:Array;
      
      public function _SafeCls_4224()
      {
         super();
      }
      
      public function get synchronizationCount() : int
      {
         return _SafeStr_8103;
      }
      
      public function get playList() : Array
      {
         return _SafeStr_8730;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8103 = -1;
         _SafeStr_8730 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc2_:String = null;
         _SafeStr_8103 = param1.readInteger();
         var _loc3_:int = param1.readInteger();
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc7_ = param1.readInteger();
            _loc4_ = param1.readInteger();
            _loc5_ = param1.readString();
            _loc2_ = param1.readString();
            _SafeStr_8730.push(new _SafeCls_2388(_loc7_,_loc4_,_loc5_,_loc2_));
            _loc6_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2388 = "_-nb"
 * @identifier _SafeCls_4224 = "_-n1V"
 * @identifier _SafePkg_2389 = "_-92d"
 * @identifier _SafePkg_2899 = "_-S1B"
 * @identifier _SafeStr_8103 = "_-020"
 * @identifier _SafeStr_8730 = "_-52i"
 */
