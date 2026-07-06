package _SafePkg_2020
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3080 implements IMessageComposer
   {
      
      private var _SafeStr_7323:Array;
      
      private const _SafeStr_11417:int = 5;
      
      public function _SafeCls_3080()
      {
         super();
         _SafeStr_7323 = [];
      }
      
      public function addActivatedBadge(param1:String) : void
      {
         if(_SafeStr_7323.length >= 5)
         {
            return;
         }
         _SafeStr_7323.push(param1);
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            if(_loc2_ <= _SafeStr_7323.length)
            {
               _loc1_.push(_loc2_);
               _loc1_.push(_SafeStr_7323[_loc2_ - 1]);
            }
            else
            {
               _loc1_.push(_loc2_);
               _loc1_.push("");
            }
            _loc2_++;
         }
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3080 = "_-7v"
 * @identifier _SafePkg_2020 = "_-G5"
 * @identifier _SafeStr_7323 = "_-D2Z"
 * @identifier _SafeStr_11417 = "_-f1"
 */
