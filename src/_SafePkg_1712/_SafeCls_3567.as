package _SafePkg_1712
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IPreEncryptionMessage;
   import flash.system.Capabilities;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3567 implements IMessageComposer, IPreEncryptionMessage
   {
      
      private var _SafeStr_10360:String = "FLASH29";
      
      public function _SafeCls_3567()
      {
         super();
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         var _loc1_:int = 0;
         if(Capabilities.os.indexOf("Windows") >= 0)
         {
            _loc1_ = 6;
         }
         else if(Capabilities.os.indexOf("Mac") >= 0)
         {
            _loc1_ = 5;
         }
         else if(Capabilities.os.indexOf("Linux") >= 0)
         {
            _loc1_ = 7;
         }
         return new Array("WIN63-202607011411-782849652",_SafeStr_10360,_loc1_,4);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3567 = "_-21W"
 * @identifier _SafePkg_1712 = "_-kO"
 * @identifier _SafeStr_10360 = "_-N2b"
 */
