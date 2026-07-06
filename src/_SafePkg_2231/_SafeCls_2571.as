package _SafePkg_2231
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2571 implements IMessageParser
   {
      
      private var _issues:Array;
      
      private var _SafeStr_9873:Boolean;
      
      private var _SafeStr_9991:int;
      
      public function _SafeCls_2571()
      {
         super();
      }
      
      public function get issues() : Array
      {
         return _issues;
      }
      
      public function get retryEnabled() : Boolean
      {
         return _SafeStr_9873;
      }
      
      public function get retryCount() : int
      {
         return _SafeStr_9991;
      }
      
      public function flush() : Boolean
      {
         _issues = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:String = null;
         var _loc4_:_SafeCls_3400 = null;
         _issues = [];
         var _loc6_:int = param1.readInteger();
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _loc3_ = param1.readInteger();
            _loc2_ = param1.readInteger();
            _loc5_ = param1.readString();
            _loc4_ = new _SafeCls_3400(_loc3_,0,0,0,0,0,0,0,null,0,null,_loc2_,_loc5_,null,0,[]);
            _issues.push(_loc4_);
            _loc7_++;
         }
         _SafeStr_9873 = param1.readBoolean();
         _SafeStr_9991 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2571 = "_-HV"
 * @identifier _SafeCls_3400 = "_-71T"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_9873 = "_-eh"
 * @identifier _SafeStr_9991 = "_-71o"
 */
