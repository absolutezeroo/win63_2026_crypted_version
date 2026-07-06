package _SafePkg_2524
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3738 implements IMessageParser
   {
      
      private var _SafeStr_7722:int;
      
      private var _SafeStr_7746:int;
      
      private var _SafeStr_8845:Boolean;
      
      private var _SafeStr_9210:Boolean;
      
      private var _SafeStr_8875:Boolean;
      
      private var _SafeStr_8927:Boolean;
      
      public function _SafeCls_3738()
      {
         super();
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_7722;
      }
      
      public function get petId() : int
      {
         return _SafeStr_7746;
      }
      
      public function get canBreed() : Boolean
      {
         return _SafeStr_8845;
      }
      
      public function get canHarvest() : Boolean
      {
         return _SafeStr_9210;
      }
      
      public function get canRevive() : Boolean
      {
         return _SafeStr_8875;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function get hasBreedingPermission() : Boolean
      {
         return _SafeStr_8927;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7722 = param1.readInteger();
         _SafeStr_7746 = param1.readInteger();
         _SafeStr_8845 = param1.readBoolean();
         _SafeStr_9210 = param1.readBoolean();
         _SafeStr_8875 = param1.readBoolean();
         _SafeStr_8927 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3738 = "_-91L"
 * @identifier _SafePkg_2524 = "_-V2q"
 * @identifier _SafeStr_7722 = "_-Ic"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 * @identifier _SafeStr_8845 = "_-G2P"
 * @identifier _SafeStr_8875 = "_-r1c"
 * @identifier _SafeStr_8927 = "_-91P"
 * @identifier _SafeStr_9210 = "_-l"
 */
