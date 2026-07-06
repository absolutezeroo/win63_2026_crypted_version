package _SafePkg_2740
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4418 implements IMessageParser
   {
      
      private var _SafeStr_7576:String;
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_7153:Vector.<_SafeCls_4371>;
      
      private var _SafeStr_7269:Vector.<_SafeCls_4370>;
      
      public function _SafeCls_4418()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7576 = null;
         _SafeStr_7153 = null;
         _SafeStr_7269 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7576 = param1.readString();
         _SafeStr_6012 = param1.readInteger();
         _SafeStr_7153 = new Vector.<_SafeCls_4371>();
         var _loc4_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _SafeStr_7153.push(new _SafeCls_4371(param1));
            _loc3_++;
         }
         _SafeStr_7269 = new Vector.<_SafeCls_4370>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7269.push(new _SafeCls_4370(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get talentTrackName() : String
      {
         return _SafeStr_7576;
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
      
      public function get rewardPerks() : Vector.<_SafeCls_4371>
      {
         return _SafeStr_7153;
      }
      
      public function get rewardProducts() : Vector.<_SafeCls_4370>
      {
         return _SafeStr_7269;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4370 = "_-b0"
 * @identifier _SafeCls_4371 = "_-i10"
 * @identifier _SafeCls_4418 = "_-wS"
 * @identifier _SafePkg_2740 = "_-q0"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_7153 = "_-Eu"
 * @identifier _SafeStr_7269 = "_-C2N"
 * @identifier _SafeStr_7576 = "_-V2s"
 */
