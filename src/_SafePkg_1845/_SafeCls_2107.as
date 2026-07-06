package _SafePkg_1845
{
   import _SafePkg_2008._SafeCls_2172;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2107
   {
      
      private var _SafeStr_8232:String;
      
      private var _SafeStr_7667:String;
      
      private var _SafeStr_7495:Vector.<_SafeCls_2012>;
      
      public function _SafeCls_2107(param1:IMessageDataWrapper, param2:_SafeCls_2012 = null)
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _SafeStr_7495 = new Vector.<_SafeCls_2012>(0);
         super();
         if(param2 != null)
         {
            _SafeStr_8232 = param2.searchCode;
            _SafeStr_7667 = param2.text;
            _SafeStr_7495.push(param2);
         }
         else
         {
            _SafeStr_8232 = param1.readString();
            _SafeStr_7667 = param1.readString();
            _loc3_ = param1.readInteger();
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _SafeStr_7495.push(new _SafeCls_2012(param1));
               _loc4_++;
            }
         }
      }
      
      public function get searchCodeOriginal() : String
      {
         return _SafeStr_8232;
      }
      
      public function get filteringData() : String
      {
         return _SafeStr_7667;
      }
      
      public function get blocks() : Vector.<_SafeCls_2012>
      {
         return _SafeStr_7495;
      }
      
      public function findGuestRoom(param1:int) : _SafeCls_2172
      {
         var _loc3_:_SafeCls_2172 = null;
         for each(var _loc2_ in _SafeStr_7495)
         {
            _loc3_ = _loc2_.findGuestRoom(param1);
            if(_loc3_ != null)
            {
               return _loc3_;
            }
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2012 = "_-N1i"
 * @identifier _SafeCls_2107 = "_-22j"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafePkg_1845 = "_-72i"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_7495 = "_-a22"
 * @identifier _SafeStr_7667 = "_-A1q"
 * @identifier _SafeStr_8232 = "_-2K"
 */
