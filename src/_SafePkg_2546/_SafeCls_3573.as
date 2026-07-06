package _SafePkg_2546
{
   import _SafePkg_2651._SafeCls_2650;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3573 implements IMessageParser
   {
      
      private var _SafeStr_7545:int;
      
      private var _SafeStr_7173:Array;
      
      private var _SafeStr_7575:int;
      
      private var _SafeStr_7587:int;
      
      private var _SafeStr_7921:int;
      
      private var _SafeStr_7418:Array;
      
      private var _SafeStr_8246:int;
      
      private var _SafeStr_7704:int;
      
      public function _SafeCls_3573()
      {
         super();
      }
      
      public function get firstUserID() : int
      {
         return _SafeStr_7545;
      }
      
      public function get firstUserItemArray() : Array
      {
         return _SafeStr_7173;
      }
      
      public function get firstUserNumItems() : int
      {
         return _SafeStr_7575;
      }
      
      public function get firstUserNumCredits() : int
      {
         return _SafeStr_7587;
      }
      
      public function get secondUserID() : int
      {
         return _SafeStr_7921;
      }
      
      public function get secondUserItemArray() : Array
      {
         return _SafeStr_7418;
      }
      
      public function get secondUserNumItems() : int
      {
         return _SafeStr_8246;
      }
      
      public function get secondUserNumCredits() : int
      {
         return _SafeStr_7704;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7545 = -1;
         _SafeStr_7173 = null;
         _SafeStr_7575 = 0;
         _SafeStr_7587 = 0;
         _SafeStr_7921 = -1;
         _SafeStr_7418 = null;
         _SafeStr_8246 = 0;
         _SafeStr_7704 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7545 = param1.readInteger();
         _SafeStr_7173 = [];
         if(!parseItemData(param1,_SafeStr_7173))
         {
            return false;
         }
         _SafeStr_7575 = param1.readInteger();
         _SafeStr_7587 = param1.readInteger();
         _SafeStr_7921 = param1.readInteger();
         _SafeStr_7418 = [];
         if(!parseItemData(param1,_SafeStr_7418))
         {
            return false;
         }
         _SafeStr_8246 = param1.readInteger();
         _SafeStr_7704 = param1.readInteger();
         return true;
      }
      
      private function parseItemData(param1:IMessageDataWrapper, param2:Array) : Boolean
      {
         var _loc3_:int = 0;
         _loc3_ = param1.readInteger();
         while(_loc3_ > 0)
         {
            param2.push(new _SafeCls_2650(param1));
            _loc3_--;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2650 = "_-X12"
 * @identifier _SafeCls_3573 = "_-z1l"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafePkg_2651 = "_-vf"
 * @identifier _SafeStr_7173 = "_-HI"
 * @identifier _SafeStr_7418 = "_-FA"
 * @identifier _SafeStr_7545 = "_-q1z"
 * @identifier _SafeStr_7575 = "_-u18"
 * @identifier _SafeStr_7587 = "_-82V"
 * @identifier _SafeStr_7704 = "_-62V"
 * @identifier _SafeStr_7921 = "_-82v"
 * @identifier _SafeStr_8246 = "_-p17"
 */
