package _SafePkg_2184
{
   import _SafePkg_2102._SafeCls_2808;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2919 implements IMessageParser
   {
      
      private var _SafeStr_4940:Array = [];
      
      public function _SafeCls_2919()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4940 = [];
         return true;
      }
      
      public function getObjectCount() : int
      {
         return _SafeStr_4940.length;
      }
      
      public function getObject(param1:int) : _SafeCls_2808
      {
         if(param1 < 0 || param1 >= getObjectCount())
         {
            return null;
         }
         var _loc2_:_SafeCls_2808 = _SafeStr_4940[param1] as _SafeCls_2808;
         if(_loc2_ != null)
         {
            _loc2_.setReadOnly();
         }
         return _loc2_;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:String = null;
         var _loc8_:_SafeCls_2808 = null;
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_4940 = [];
         var _loc5_:_SafeCls_481 = new _SafeCls_481();
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc6_ = param1.readInteger();
            _loc2_ = param1.readString();
            _loc5_.add(_loc6_,_loc2_);
            _loc4_++;
         }
         var _loc7_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc7_)
         {
            _loc8_ = _SafeCls_4400.parseObjectData(param1);
            if(_loc8_ != null)
            {
               _loc8_.ownerName = _loc5_.getValue(_loc8_.ownerId);
               _SafeStr_4940.push(_loc8_);
            }
            _loc4_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2808 = "_-B1n"
 * @identifier _SafeCls_2919 = "_-hd"
 * @identifier _SafeCls_4400 = "_-S25"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4940 = "_-vS"
 */
