package _SafePkg_2643
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2997 implements IMessageParser
   {
      
      private var _SafeStr_5621:Vector.<_SafeCls_2642>;
      
      public function _SafeCls_2997()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5621 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_2642 = null;
         _SafeStr_5621 = new Vector.<_SafeCls_2642>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new _SafeCls_2642();
            _loc4_.code = param1.readString();
            _loc4_.errorMessage = param1.readString();
            _loc4_.isAllowed = param1.readBoolean();
            _SafeStr_5621.push(_loc4_);
            _loc3_++;
         }
         return true;
      }
      
      public function getPerks() : Vector.<_SafeCls_2642>
      {
         return _SafeStr_5621;
      }
      
      public function isPerkAllowed(param1:String) : Boolean
      {
         var _loc2_:_SafeCls_2642 = getPerk(param1);
         return _loc2_ != null && _loc2_.isAllowed;
      }
      
      public function getPerk(param1:String) : _SafeCls_2642
      {
         for each(var _loc2_ in _SafeStr_5621)
         {
            if(_loc2_.code == param1)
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
 * @identifier _SafeCls_2642 = "_-Rt"
 * @identifier _SafeCls_2997 = "_-b5"
 * @identifier _SafePkg_2643 = "_-32t"
 * @identifier _SafeStr_5621 = "_-L2e"
 */
