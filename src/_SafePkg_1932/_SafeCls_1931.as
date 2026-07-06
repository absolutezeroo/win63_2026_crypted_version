package _SafePkg_1932
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1931 implements IMessageParser
   {
      
      private var _SafeStr_9363:int;
      
      private var _SafeStr_9052:int;
      
      private var _historyLength:int;
      
      private var _SafeStr_8770:Array;
      
      private var _averagePrices:Array;
      
      private var _SafeStr_8447:Array;
      
      private var _SafeStr_9664:int;
      
      private var _SafeStr_9823:int;
      
      private var _SafeStr_9136:int;
      
      private var _SafeStr_7350:int;
      
      public function _SafeCls_1931()
      {
         super();
      }
      
      public function get averagePrice() : int
      {
         return _SafeStr_9363;
      }
      
      public function get offerCount() : int
      {
         return _SafeStr_9052;
      }
      
      public function get historyLength() : int
      {
         return _historyLength;
      }
      
      public function get dayOffsets() : Array
      {
         return _SafeStr_8770;
      }
      
      public function get averagePrices() : Array
      {
         return _averagePrices;
      }
      
      public function get soldAmounts() : Array
      {
         return _SafeStr_8447;
      }
      
      public function get furniTypeId() : int
      {
         return _SafeStr_9664;
      }
      
      public function get furniCategoryId() : int
      {
         return _SafeStr_9823;
      }
      
      public function get lowestCurrentPrice() : int
      {
         return _SafeStr_9136;
      }
      
      public function get suggestedPrice() : int
      {
         return _SafeStr_7350;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_9363 = param1.readInteger();
         _SafeStr_9052 = param1.readInteger();
         _historyLength = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _SafeStr_8770 = [];
         _averagePrices = [];
         _SafeStr_8447 = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8770.push(param1.readInteger());
            _averagePrices.push(param1.readInteger());
            _SafeStr_8447.push(param1.readInteger());
            _loc3_++;
         }
         _SafeStr_9823 = param1.readInteger();
         _SafeStr_9664 = param1.readInteger();
         _SafeStr_9136 = param1.readInteger();
         _SafeStr_7350 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1931 = "_-I24"
 * @identifier _SafePkg_1932 = "_-W1S"
 * @identifier _SafeStr_7350 = "_-nE"
 * @identifier _SafeStr_8447 = "_-pv"
 * @identifier _SafeStr_8770 = "_-92r"
 * @identifier _SafeStr_9052 = "_-J2S"
 * @identifier _SafeStr_9136 = "_-H2o"
 * @identifier _SafeStr_9363 = "_-4i"
 * @identifier _SafeStr_9664 = "_-Y13"
 * @identifier _SafeStr_9823 = "_-T1e"
 */
