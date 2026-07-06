package _SafePkg_2554
{
   import _SafePkg_1735._SafeCls_4162;
   import _SafePkg_1735._SafeCls_4077;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3500 implements IMessageParser
   {
      
      private var _SafeStr_8069:int;
      
      private var _pet1:_SafeCls_4162;
      
      private var _pet2:_SafeCls_4162;
      
      private var _rarityCategories:Array;
      
      private var _SafeStr_9129:int;
      
      public function _SafeCls_3500()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8069 = 0;
         if(_pet1)
         {
            _pet1.dispose();
            _pet1 = null;
         }
         if(_pet2)
         {
            _pet2.dispose();
            _pet2 = null;
         }
         for each(var _loc1_ in _rarityCategories)
         {
            _loc1_.dispose();
         }
         _rarityCategories = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         _SafeStr_8069 = param1.readInteger();
         _pet1 = new _SafeCls_4162(param1);
         _pet2 = new _SafeCls_4162(param1);
         var _loc3_:int = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _rarityCategories.push(new _SafeCls_4077(param1));
            _loc2_++;
         }
         _SafeStr_9129 = param1.readInteger();
         return true;
      }
      
      public function get nestId() : int
      {
         return _SafeStr_8069;
      }
      
      public function get pet1() : _SafeCls_4162
      {
         return _pet1;
      }
      
      public function get pet2() : _SafeCls_4162
      {
         return _pet2;
      }
      
      public function get rarityCategories() : Array
      {
         return _rarityCategories;
      }
      
      public function get resultPetType() : int
      {
         return _SafeStr_9129;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3500 = "_-E2B"
 * @identifier _SafeCls_4077 = "_-eV"
 * @identifier _SafeCls_4162 = "_-12I"
 * @identifier _SafePkg_1735 = "_-M2g"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_8069 = "_-R1y"
 * @identifier _SafeStr_9129 = "_-b1H"
 */
