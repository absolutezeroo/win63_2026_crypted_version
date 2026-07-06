package _SafePkg_2740
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.utils._SafeCls_2916;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4409
   {
      
      public static const STATE_LOCKED:int = 0;
      
      public static const _SafeStr_10673:int = 1;
      
      public static const _SafeStr_10869:int = 2;
      
      private var _name:String;
      
      private var _SafeStr_6285:int;
      
      private var _levels:Vector.<_SafeCls_2739>;
      
      public function _SafeCls_4409()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_2739 = null;
         _name = param1.readString();
         _levels = new Vector.<_SafeCls_2739>();
         var _loc2_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = new _SafeCls_2739();
            _loc3_.parse(param1);
            if(_loc3_.state == 1)
            {
               _SafeStr_6285 = _loc4_;
            }
            _levels.push(_loc3_);
            _loc4_++;
         }
      }
      
      public function findTaskByAchievementId(param1:int) : _SafeCls_4445
      {
         var _loc3_:_SafeCls_4445 = null;
         var _loc4_:_SafeCls_4445 = null;
         for each(var _loc2_ in _levels)
         {
            if(_loc2_.state != 0)
            {
               _loc3_ = _loc2_.findTaskByAchievementId(param1);
               if(_loc3_ != null)
               {
                  _loc4_ = _loc3_;
               }
            }
         }
         return _loc4_;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get levels() : Vector.<_SafeCls_2739>
      {
         return _levels;
      }
      
      public function get progressPerLevel() : Number
      {
         if(_levels.length > 0)
         {
            return 1 / _levels.length;
         }
         return 0;
      }
      
      public function get totalProgress() : Number
      {
         var _loc1_:Number = NaN;
         if(_levels.length > 0)
         {
            _loc1_ = _levels[_SafeStr_6285].levelProgress;
            return _SafeCls_2916.clamp(_SafeStr_6285 * progressPerLevel + _loc1_ * progressPerLevel);
         }
         return 0;
      }
      
      public function get progressForCurrentLevel() : Number
      {
         if(_levels.length > 0)
         {
            return _SafeStr_6285 * progressPerLevel;
         }
         return 0;
      }
      
      public function removeFirstLevel() : void
      {
         _levels.shift();
         _SafeStr_6285 = Math.max(0,_SafeStr_6285 - 1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2739 = "_-Kv"
 * @identifier _SafeCls_2916 = "_-Y1A"
 * @identifier _SafeCls_4409 = "_-X1"
 * @identifier _SafeCls_4445 = "_-ll"
 * @identifier _SafePkg_2740 = "_-q0"
 * @identifier _SafeStr_6285 = "_-l14"
 * @identifier _SafeStr_10673 = "_-J2t"
 * @identifier _SafeStr_10869 = "_-K25"
 */
