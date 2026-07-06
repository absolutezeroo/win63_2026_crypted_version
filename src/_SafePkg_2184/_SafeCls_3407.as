package _SafePkg_2184
{
   import _SafePkg_2102._SafeCls_2821;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.room.utils.Vector3d;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3407 implements IMessageParser
   {
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_7493:Array;
      
      private var _SafeStr_4736:_SafeCls_2821 = null;
      
      public function _SafeCls_3407()
      {
         super();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get avatar() : _SafeCls_2821
      {
         return _SafeStr_4736;
      }
      
      public function get objectList() : Array
      {
         return _SafeStr_7493;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4872 = -1;
         _SafeStr_4736 = null;
         _SafeStr_7493 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc14_:int = 0;
         var _loc7_:_SafeCls_2821 = null;
         var _loc2_:Vector3d = null;
         var _loc9_:Vector3d = null;
         var _loc12_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc6_:int = 0;
         if(param1 == null)
         {
            return false;
         }
         var _loc10_:Number = param1.readInteger();
         var _loc11_:Number = param1.readInteger();
         var _loc5_:Number = param1.readInteger();
         var _loc4_:Number = param1.readInteger();
         var _loc8_:int = param1.readInteger();
         _SafeStr_7493 = [];
         _loc6_ = 0;
         while(_loc6_ < _loc8_)
         {
            _loc14_ = param1.readInteger();
            _loc12_ = Number(param1.readString());
            _loc3_ = Number(param1.readString());
            _loc2_ = new Vector3d(_loc10_,_loc11_,_loc12_);
            _loc9_ = new Vector3d(_loc5_,_loc4_,_loc3_);
            _loc7_ = new _SafeCls_2821(_loc14_,_loc2_,_loc9_);
            _SafeStr_7493.push(_loc7_);
            _loc6_++;
         }
         _SafeStr_4872 = param1.readInteger();
         if(!param1.bytesAvailable)
         {
            return true;
         }
         var _loc13_:int;
         switch(_loc13_ = param1.readInteger())
         {
            default:
               _SafeCls_51.log("** Incompatible character movetype!");
               break;
            case 1:
               _loc14_ = param1.readInteger();
               _loc12_ = Number(param1.readString());
               _loc3_ = Number(param1.readString());
               _loc2_ = new Vector3d(_loc10_,_loc11_,_loc12_);
               _loc9_ = new Vector3d(_loc5_,_loc4_,_loc3_);
               _SafeStr_4736 = new _SafeCls_2821(_loc14_,_loc2_,_loc9_,"mv");
               break;
            case 2:
               _loc14_ = param1.readInteger();
               _loc12_ = Number(param1.readString());
               _loc3_ = Number(param1.readString());
               _loc2_ = new Vector3d(_loc10_,_loc11_,_loc12_);
               _loc9_ = new Vector3d(_loc5_,_loc4_,_loc3_);
               _SafeStr_4736 = new _SafeCls_2821(_loc14_,_loc2_,_loc9_,"sld");
               break;
            case 0:
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_2821 = "_-m4"
 * @identifier _SafeCls_3407 = "_-G2f"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4736 = "_-v7"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7493 = "_-N2V"
 */
