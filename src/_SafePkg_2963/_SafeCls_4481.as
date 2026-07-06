package _SafePkg_2963
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4481
   {
      
      public static const _SafeStr_11414:int = 0;
      
      public static const _SafeStr_11256:int = 1;
      
      public static const _SafeStr_11106:int = 2;
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_5263:String;
      
      private var _SafeStr_9674:String;
      
      private var _SafeStr_9178:String;
      
      private var _SafeStr_10107:int;
      
      private var _SafeStr_9156:String;
      
      private var _SafeStr_4899:String;
      
      public function _SafeCls_4481(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4872 = param1.readInteger();
         _SafeStr_5263 = param1.readString();
         _SafeStr_9674 = param1.readString();
         _SafeStr_9178 = param1.readString();
         _SafeStr_10107 = param1.readInteger();
         _SafeStr_9156 = param1.readString();
         _SafeStr_4899 = param1.readString();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get title() : String
      {
         return _SafeStr_5263;
      }
      
      public function get bodyText() : String
      {
         return _SafeStr_9674;
      }
      
      public function get buttonText() : String
      {
         return _SafeStr_9178;
      }
      
      public function get linkType() : int
      {
         return _SafeStr_10107;
      }
      
      public function get linkContent() : String
      {
         return _SafeStr_9156;
      }
      
      public function get imageUrl() : String
      {
         return _SafeStr_4899;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4481 = "_-fy"
 * @identifier _SafePkg_2963 = "_-W1l"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4899 = "_-D11"
 * @identifier _SafeStr_5263 = "_-41i"
 * @identifier _SafeStr_9156 = "_-g7"
 * @identifier _SafeStr_9178 = "_-L2b"
 * @identifier _SafeStr_9674 = "_-61N"
 * @identifier _SafeStr_10107 = "_-e1S"
 * @identifier _SafeStr_11106 = "_-M1g"
 * @identifier _SafeStr_11256 = "_-jB"
 * @identifier _SafeStr_11414 = "_-f1p"
 */
