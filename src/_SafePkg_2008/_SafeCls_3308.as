package _SafePkg_2008
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3308
   {
      
      private var _SafeStr_9503:int;
      
      private var _SafeStr_8669:String;
      
      private var _SafeStr_5208:Boolean;
      
      private var _SafeStr_9311:Boolean;
      
      private var _SafeStr_10055:String;
      
      private var _SafeStr_7927:String;
      
      private var _SafeStr_9999:Boolean;
      
      public function _SafeCls_3308(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9503 = param1.readInteger();
         _SafeStr_8669 = param1.readString();
         _SafeStr_5208 = param1.readBoolean();
         _SafeStr_9311 = param1.readBoolean();
         _SafeStr_10055 = param1.readString();
         _SafeStr_7927 = param1.readString();
         _SafeStr_9999 = param1.readBoolean();
      }
      
      public function get nodeId() : int
      {
         return _SafeStr_9503;
      }
      
      public function get nodeName() : String
      {
         return _SafeStr_8669;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_5208;
      }
      
      public function get automatic() : Boolean
      {
         return _SafeStr_9311;
      }
      
      public function get staffOnly() : Boolean
      {
         return _SafeStr_9999;
      }
      
      public function get automaticCategoryKey() : String
      {
         return _SafeStr_10055;
      }
      
      public function get globalCategoryKey() : String
      {
         return _SafeStr_7927;
      }
      
      public function get visibleName() : String
      {
         return _SafeStr_7927 == "" ? _SafeStr_8669 : "${navigator.flatcategory.global." + _SafeStr_7927 + "}";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3308 = "_-P2p"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_5208 = "_-ze"
 * @identifier _SafeStr_7927 = "_-H2f"
 * @identifier _SafeStr_8669 = "_-B1t"
 * @identifier _SafeStr_9311 = "_-f0"
 * @identifier _SafeStr_9503 = "_-x14"
 * @identifier _SafeStr_9999 = "_-hY"
 * @identifier _SafeStr_10055 = "_-P2W"
 */
