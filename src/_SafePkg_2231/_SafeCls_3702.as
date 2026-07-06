package _SafePkg_2231
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3702 implements IMessageParser
   {
      
      private var _SafeStr_7490:_SafeCls_3400;
      
      public function _SafeCls_3702()
      {
         super();
      }
      
      public function get issueData() : _SafeCls_3400
      {
         return _SafeStr_7490;
      }
      
      public function flush() : Boolean
      {
         if(!_SafeStr_7490)
         {
         }
         _SafeStr_7490 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc7_:int = 0;
         var _loc3_:int = param1.readInteger();
         var _loc16_:int = param1.readInteger();
         var _loc19_:int = param1.readInteger();
         var _loc17_:int = param1.readInteger();
         var _loc4_:Number = param1.readInteger();
         var _loc8_:int = param1.readInteger();
         var _loc5_:int = param1.readInteger();
         var _loc18_:int = param1.readInteger();
         var _loc14_:String = param1.readString();
         var _loc15_:int = param1.readInteger();
         var _loc11_:String = param1.readString();
         var _loc2_:int = param1.readInteger();
         var _loc13_:String = param1.readString();
         var _loc9_:String = param1.readString();
         var _loc10_:int = param1.readInteger();
         var _loc12_:int = param1.readInteger();
         var _loc6_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc12_)
         {
            _loc6_.push(new _SafeCls_4159(param1));
            _loc7_++;
         }
         _SafeStr_7490 = new _SafeCls_3400(_loc3_,_loc16_,_loc19_,_loc17_,_loc4_,_loc8_,_loc5_,_loc18_,_loc14_,_loc15_,_loc11_,_loc2_,_loc13_,_loc9_,_loc10_,_loc6_);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3400 = "_-71T"
 * @identifier _SafeCls_3702 = "_-AH"
 * @identifier _SafeCls_4159 = "_-Q1"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_7490 = "_-6d"
 */
