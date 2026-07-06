package _SafePkg_1891
{
   import _SafePkg_1731._SafeCls_3300;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2978 implements IMessageParser
   {
      
      private var _SafeStr_5971:int;
      
      private var _selectedBadges:Array;
      
      public function _SafeCls_2978()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5971 = -1;
         _selectedBadges = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         _SafeStr_5971 = param1.readInteger();
         var _loc6_:int = param1.readInteger();
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _loc2_ = param1.readInteger();
            _loc3_ = param1.readString();
            _loc5_ = param1.readInteger();
            _loc4_ = param1.readInteger();
            _selectedBadges.push(new _SafeCls_3300(_loc2_,_loc3_,_loc5_,_loc4_));
            _loc7_++;
         }
         return true;
      }
      
      public function get selectedBadges() : Array
      {
         return _selectedBadges;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2978 = "_-N2D"
 * @identifier _SafeCls_3300 = "_-R23"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_5971 = "_-E11"
 */
