package _SafePkg_2740
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.utils._SafeCls_2916;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2739
   {
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_5990:Vector.<_SafeCls_4445> = new Vector.<_SafeCls_4445>();
      
      private var _SafeStr_7153:Vector.<_SafeCls_4371> = new Vector.<_SafeCls_4371>();
      
      private var _SafeStr_7269:Vector.<_SafeCls_4370> = new Vector.<_SafeCls_4370>();
      
      public function _SafeCls_2739()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _SafeStr_6012 = param1.readInteger();
         _SafeStr_4597 = param1.readInteger();
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_5990.push(new _SafeCls_4445(param1));
            _loc3_++;
         }
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7153.push(new _SafeCls_4371(param1));
            _loc3_++;
         }
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7269.push(new _SafeCls_4370(param1));
            _loc3_++;
         }
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
      
      public function set level(param1:int) : void
      {
         _SafeStr_6012 = param1;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function set state(param1:int) : void
      {
         _SafeStr_4597 = param1;
      }
      
      public function get tasks() : Vector.<_SafeCls_4445>
      {
         return _SafeStr_5990;
      }
      
      public function get rewardPerks() : Vector.<_SafeCls_4371>
      {
         return _SafeStr_7153;
      }
      
      public function get rewardProducts() : Vector.<_SafeCls_4370>
      {
         return _SafeStr_7269;
      }
      
      public function get rewardCount() : int
      {
         return _SafeStr_7153.length + _SafeStr_7269.length;
      }
      
      public function get levelProgress() : Number
      {
         var _loc2_:Number = 1 / _SafeStr_5990.length;
         var _loc3_:Number = 0;
         for each(var _loc1_ in _SafeStr_5990)
         {
            if(_loc1_.state == 2)
            {
               _loc3_ += _loc2_;
            }
         }
         return _SafeCls_2916.clamp(_loc3_);
      }
      
      public function findTaskByAchievementId(param1:int) : _SafeCls_4445
      {
         for each(var _loc2_ in _SafeStr_5990)
         {
            if(_loc2_.achievementId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2739 = "_-Kv"
 * @identifier _SafeCls_2916 = "_-Y1A"
 * @identifier _SafeCls_4370 = "_-b0"
 * @identifier _SafeCls_4371 = "_-i10"
 * @identifier _SafeCls_4445 = "_-ll"
 * @identifier _SafePkg_2740 = "_-q0"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_5990 = "_-4L"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_7153 = "_-Eu"
 * @identifier _SafeStr_7269 = "_-C2N"
 */
