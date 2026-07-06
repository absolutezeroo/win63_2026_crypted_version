package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3437 implements IMessageParser
   {
      
      private var _SafeStr_8152:Boolean = false;
      
      private var _SafeStr_7386:Number = 1;
      
      private var _SafeStr_6797:Number = 1;
      
      public function _SafeCls_3437()
      {
         super();
      }
      
      public function get wallsHidden() : Boolean
      {
         return _SafeStr_8152;
      }
      
      public function get wallThicknessMultiplier() : Number
      {
         return _SafeStr_7386;
      }
      
      public function get floorThicknessMultiplier() : Number
      {
         return _SafeStr_6797;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8152 = false;
         _SafeStr_7386 = 1;
         _SafeStr_6797 = 1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_8152 = param1.readBoolean();
         var _loc3_:int = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         if(_loc3_ < -2)
         {
            _loc3_ = -2;
         }
         else if(_loc3_ > 1)
         {
            _loc3_ = 1;
         }
         if(_loc2_ < -2)
         {
            _loc2_ = -2;
         }
         else if(_loc2_ > 1)
         {
            _loc2_ = 1;
         }
         _SafeStr_7386 = Math.pow(2,_loc3_);
         _SafeStr_6797 = Math.pow(2,_loc2_);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3437 = "_-Z1D"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_6797 = "_-A2t"
 * @identifier _SafeStr_7386 = "_-wa"
 * @identifier _SafeStr_8152 = "_-u1K"
 */
