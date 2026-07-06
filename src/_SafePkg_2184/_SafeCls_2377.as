package _SafePkg_2184
{
   import _SafePkg_2102._SafeCls_3191;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.room.IStuffData;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2377 implements IMessageParser
   {
      
      private var _SafeStr_4940:Array = [];
      
      public function _SafeCls_2377()
      {
         super();
      }
      
      public function get objectCount() : int
      {
         return _SafeStr_4940.length;
      }
      
      public function getObjectData(param1:int) : _SafeCls_3191
      {
         if(param1 < 0 || param1 >= objectCount)
         {
            return null;
         }
         return _SafeStr_4940[param1];
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4940 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:IStuffData = null;
         var _loc6_:int = 0;
         var _loc7_:Number = NaN;
         if(param1 == null)
         {
            return false;
         }
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = param1.readInteger();
            _loc2_ = _SafeCls_4400.parseStuffData(param1);
            _loc6_ = 0;
            _loc7_ = parseFloat(_loc2_.getLegacyString());
            if(!isNaN(_loc7_))
            {
               _loc6_ = int(_loc2_.getLegacyString());
            }
            _SafeStr_4940.push(new _SafeCls_3191(_loc5_,_loc6_,_loc2_));
            _loc4_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2377 = "_-823"
 * @identifier _SafeCls_3191 = "_-I1n"
 * @identifier _SafeCls_4400 = "_-S25"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4940 = "_-vS"
 */
