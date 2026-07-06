package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2463 implements IMessageParser
   {
      
      public static var _SafeStr_10291:int = 0;
      
      public static var _SafeStr_11528:int = 1;
      
      private var _typeCode:int;
      
      private var _SafeStr_7494:int;
      
      private var _offerId:int;
      
      private var _SafeStr_5176:String;
      
      private var _SafeStr_4555:int;
      
      private var _SafeStr_4557:int;
      
      private var _SafeStr_4615:int;
      
      private var _SafeStr_8549:String;
      
      public function _SafeCls_2463()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _typeCode = param1.readInteger();
         _SafeStr_7494 = param1.readInteger();
         _offerId = param1.readInteger();
         _SafeStr_5176 = param1.readString();
         if(_typeCode == _SafeStr_10291)
         {
            _SafeStr_4555 = param1.readInteger();
            _SafeStr_4557 = param1.readInteger();
            _SafeStr_4615 = param1.readInteger();
         }
         else
         {
            _SafeStr_8549 = param1.readString();
         }
         return true;
      }
      
      public function get typeCode() : int
      {
         return _typeCode;
      }
      
      public function get pageId() : int
      {
         return _SafeStr_7494;
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get extraParam() : String
      {
         return _SafeStr_5176;
      }
      
      public function get x() : int
      {
         return _SafeStr_4555;
      }
      
      public function get y() : int
      {
         return _SafeStr_4557;
      }
      
      public function get direction() : int
      {
         return _SafeStr_4615;
      }
      
      public function get wallLocation() : String
      {
         return _SafeStr_8549;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2463 = "_-e1u"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_5176 = "_-oM"
 * @identifier _SafeStr_7494 = "_-N2s"
 * @identifier _SafeStr_8549 = "_-B2F"
 * @identifier _SafeStr_10291 = "_-N1P"
 * @identifier _SafeStr_11528 = "_-k6"
 */
