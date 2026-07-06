package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room.object.data._SafeCls_1945;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3970 implements IMessageParser
   {
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_4597:int = 0;
      
      private var _SafeStr_4556:IStuffData;
      
      public function _SafeCls_3970()
      {
         super();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function get data() : IStuffData
      {
         return _SafeStr_4556;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4597 = 0;
         _SafeStr_4556 = new _SafeCls_1945() as IStuffData;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         var _loc3_:String = param1.readString();
         _SafeStr_4872 = int(_loc3_);
         _SafeStr_4556 = _SafeCls_4400.parseStuffData(param1);
         var _loc2_:Number = parseFloat(_SafeStr_4556.getLegacyString());
         if(!isNaN(_loc2_))
         {
            _SafeStr_4597 = int(_SafeStr_4556.getLegacyString());
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1945 = "_-r6"
 * @identifier _SafeCls_3970 = "_-J16"
 * @identifier _SafeCls_4400 = "_-S25"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4872 = "_-fR"
 */
