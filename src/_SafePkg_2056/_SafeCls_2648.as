package _SafePkg_2056
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2648
   {
      
      public static var _SafeStr_10265:int = 0;
      
      public static var _SafeStr_10211:int = 1;
      
      public static var _SafeStr_10353:int = 2;
      
      public static var _SafeStr_10390:int = 3;
      
      private var _SafeStr_4872:int;
      
      private var _creationTime:Number;
      
      private var _SafeStr_9853:String;
      
      private var _SafeStr_9009:int;
      
      private var _SafeStr_9226:String;
      
      private var _SafeStr_9420:Number;
      
      private var _SafeStr_10130:Boolean;
      
      private var _SafeStr_9667:Boolean;
      
      private var _SafeStr_9881:int;
      
      private var _SafeStr_9838:Number;
      
      private var _SafeStr_8838:Number;
      
      public function _SafeCls_2648(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4872 = param1.readLong();
         _creationTime = param1.readLong();
         _SafeStr_9853 = param1.readString();
         _SafeStr_9009 = param1.readInteger();
         _SafeStr_9226 = param1.readString();
         _SafeStr_9420 = param1.readLong();
         _SafeStr_10130 = param1.readBoolean();
         _SafeStr_9667 = param1.readBoolean();
         _SafeStr_9881 = param1.readByte();
         _SafeStr_9838 = param1.readLong();
         _SafeStr_8838 = param1.readLong();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get creationTime() : Number
      {
         return _creationTime;
      }
      
      public function get userMessage() : String
      {
         return _SafeStr_9853;
      }
      
      public function get userCategory() : int
      {
         return _SafeStr_9009;
      }
      
      public function get reportedAccountName() : String
      {
         return _SafeStr_9226;
      }
      
      public function get closeTime() : Number
      {
         return _SafeStr_9420;
      }
      
      public function get sanctioned() : Boolean
      {
         return _SafeStr_10130;
      }
      
      public function get sanctionGivenByAutoModeration() : Boolean
      {
         return _SafeStr_9667;
      }
      
      public function get appealStatus() : int
      {
         return _SafeStr_9881;
      }
      
      public function get appealCreationTime() : Number
      {
         return _SafeStr_9838;
      }
      
      public function get appealResolutionTime() : Number
      {
         return _SafeStr_8838;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2648 = "_-MS"
 * @identifier _SafePkg_2056 = "_-b11"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_8838 = "_-7V"
 * @identifier _SafeStr_9009 = "_-Z2R"
 * @identifier _SafeStr_9226 = "_-M3"
 * @identifier _SafeStr_9420 = "_-41a"
 * @identifier _SafeStr_9667 = "_-V2u"
 * @identifier _SafeStr_9838 = "_-i1J"
 * @identifier _SafeStr_9853 = "_-uV"
 * @identifier _SafeStr_9881 = "_-g9"
 * @identifier _SafeStr_10130 = "_-ER"
 * @identifier _SafeStr_10211 = "_-R2G"
 * @identifier _SafeStr_10265 = "_-O23"
 * @identifier _SafeStr_10353 = "_-7b"
 * @identifier _SafeStr_10390 = "_-e5"
 */
