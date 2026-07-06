package _SafePkg_1891
{
   import _SafePkg_1731._SafeCls_3225;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3883 implements IMessageParser
   {
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_7896:int;
      
      private var _SafeStr_4734:int;
      
      private var _SafeStr_7525:int;
      
      private var _totalEntries:int;
      
      private var _entries:Array;
      
      private var _ownEntry:_SafeCls_3225;
      
      public function _SafeCls_3883()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4778 = 0;
         _SafeStr_7896 = -1;
         _SafeStr_4734 = 0;
         _SafeStr_7525 = 0;
         _totalEntries = 0;
         _entries = [];
         _ownEntry = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_4778 = param1.readInteger();
         _SafeStr_7896 = param1.readInteger();
         _SafeStr_4734 = param1.readInteger();
         _SafeStr_7525 = param1.readInteger();
         _totalEntries = param1.readInteger();
         _entries = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _entries.push(new _SafeCls_3225(param1));
            _loc3_++;
         }
         if(param1.readBoolean())
         {
            _ownEntry = new _SafeCls_3225(param1);
         }
         return true;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get rarity() : int
      {
         return _SafeStr_7896;
      }
      
      public function get page() : int
      {
         return _SafeStr_4734;
      }
      
      public function get size() : int
      {
         return _SafeStr_7525;
      }
      
      public function get totalEntries() : int
      {
         return _totalEntries;
      }
      
      public function get entries() : Array
      {
         return _entries;
      }
      
      public function get ownEntry() : _SafeCls_3225
      {
         return _ownEntry;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3225 = "_-zR"
 * @identifier _SafeCls_3883 = "_-U1C"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4734 = "_-02O"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_7525 = "_-m3"
 * @identifier _SafeStr_7896 = "_-xL"
 */
