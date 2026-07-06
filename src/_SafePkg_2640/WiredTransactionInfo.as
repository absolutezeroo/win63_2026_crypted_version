package _SafePkg_2640
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class WiredTransactionInfo
   {
      
      public static var _SafeStr_11284:int = 0;
      
      public static var _SafeStr_10474:int = 1;
      
      public static var _SafeStr_11675:int = 2;
      
      public static var _SafeStr_11681:int = 3;
      
      public static var _SafeStr_10962:int = 4;
      
      private var _SafeStr_9814:Number;
      
      private var _flatId:int;
      
      private var _SafeStr_9695:int;
      
      private var _SafeStr_9018:String;
      
      private var _SafeStr_5971:int;
      
      private var _userName:String;
      
      private var _SafeStr_7929:Number;
      
      private var _SafeStr_8902:String;
      
      private var _SafeStr_9437:int;
      
      private var _SafeStr_9300:int;
      
      private var _SafeStr_9119:int;
      
      private var _SafeStr_9435:int;
      
      private var _SafeStr_9651:int;
      
      public function WiredTransactionInfo(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9814 = param1.readLong();
         _flatId = param1.readInteger();
         _SafeStr_9695 = param1.readInteger();
         _SafeStr_9018 = param1.readString();
         _SafeStr_5971 = param1.readInteger();
         _userName = param1.readString();
         _SafeStr_7929 = param1.readLong();
         _SafeStr_8902 = param1.readString();
         _SafeStr_9437 = param1.readInteger();
         _SafeStr_9300 = param1.readInteger();
         _SafeStr_9119 = param1.readInteger();
         _SafeStr_9435 = param1.readInteger();
         _SafeStr_9651 = param1.readInteger();
      }
      
      public function get transactionId() : Number
      {
         return _SafeStr_9814;
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get transactionType() : int
      {
         return _SafeStr_9695;
      }
      
      public function get transactionDefinitionInfo() : String
      {
         return _SafeStr_9018;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get timestamp() : Number
      {
         return _SafeStr_7929;
      }
      
      public function get readableTimestamp() : String
      {
         return _SafeStr_8902;
      }
      
      public function get chestCount() : int
      {
         return _SafeStr_9437;
      }
      
      public function get withdrawFurniCount() : int
      {
         return _SafeStr_9300;
      }
      
      public function get depositFurniCount() : int
      {
         return _SafeStr_9119;
      }
      
      public function get withdrawCoinsCount() : int
      {
         return _SafeStr_9435;
      }
      
      public function get depositCoinsCount() : int
      {
         return _SafeStr_9651;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7929 = "_-U2S"
 * @identifier _SafeStr_8902 = "_-O2J"
 * @identifier _SafeStr_9018 = "_-HL"
 * @identifier _SafeStr_9119 = "_-YU"
 * @identifier _SafeStr_9300 = "_-wQ"
 * @identifier _SafeStr_9435 = "_-pl"
 * @identifier _SafeStr_9437 = "_-P1j"
 * @identifier _SafeStr_9651 = "_-dH"
 * @identifier _SafeStr_9695 = "_-uB"
 * @identifier _SafeStr_9814 = "_-E1F"
 * @identifier _SafeStr_10474 = "_-j1X"
 * @identifier _SafeStr_10962 = "_-zH"
 * @identifier _SafeStr_11284 = "_-w8"
 * @identifier _SafeStr_11675 = "_-Nv"
 * @identifier _SafeStr_11681 = "_-Nz"
 */
