package _SafePkg_3851
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.utils._SafeCls_481;
   
   public class WiredVariable
   {
      
      public static var _SafeStr_4685:String = "n";
      
      private var _SafeStr_9014:String;
      
      private var _SafeStr_9526:int;
      
      private var _variableName:String;
      
      private var _SafeStr_6508:int;
      
      private var _SafeStr_5920:int;
      
      private var _SafeStr_9224:Boolean;
      
      private var _SafeStr_10109:Boolean;
      
      private var _SafeStr_9636:Boolean;
      
      private var _SafeStr_9789:Boolean;
      
      private var _SafeStr_10075:Boolean;
      
      private var _SafeStr_10088:Boolean;
      
      private var _SafeStr_9740:Boolean;
      
      private var _SafeStr_9333:Boolean;
      
      private var _SafeStr_7685:_SafeCls_481;
      
      public function WiredVariable(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:String = null;
         super();
         _SafeStr_9014 = param1.readString();
         _SafeStr_9526 = param1.readInteger();
         _variableName = param1.readString();
         _SafeStr_6508 = param1.readInteger();
         _SafeStr_5920 = param1.readInteger();
         _SafeStr_9224 = param1.readBoolean();
         _SafeStr_10109 = param1.readBoolean();
         _SafeStr_9636 = param1.readBoolean();
         _SafeStr_9789 = param1.readBoolean();
         _SafeStr_10075 = param1.readBoolean();
         _SafeStr_10088 = param1.readBoolean();
         _SafeStr_9740 = param1.readBoolean();
         _SafeStr_9333 = param1.readBoolean();
         var _loc2_:Boolean = param1.readBoolean();
         if(_loc2_)
         {
            _SafeStr_7685 = new _SafeCls_481();
            _loc3_ = param1.readInteger();
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc6_ = param1.readInteger();
               _loc5_ = param1.readString();
               _SafeStr_7685.add(_loc6_,_loc5_);
               _loc4_++;
            }
         }
      }
      
      public function get variableId() : String
      {
         return _SafeStr_9014;
      }
      
      public function get variableType() : int
      {
         return _SafeStr_9526;
      }
      
      public function get variableName() : String
      {
         return _variableName;
      }
      
      public function get availabilityType() : int
      {
         return _SafeStr_6508;
      }
      
      public function get variableTarget() : int
      {
         return _SafeStr_5920;
      }
      
      public function get alwaysAvailable() : Boolean
      {
         return _SafeStr_9224;
      }
      
      public function get canCreateAndDelete() : Boolean
      {
         return _SafeStr_10109;
      }
      
      public function get hasValue() : Boolean
      {
         return _SafeStr_9636;
      }
      
      public function get canWriteValue() : Boolean
      {
         return _SafeStr_9789;
      }
      
      public function get canInterceptChanges() : Boolean
      {
         return _SafeStr_10075;
      }
      
      public function get isInvisible() : Boolean
      {
         return _SafeStr_10088;
      }
      
      public function get canReadCreationTime() : Boolean
      {
         return _SafeStr_9740;
      }
      
      public function get canReadLastUpdateTime() : Boolean
      {
         return _SafeStr_9333;
      }
      
      public function get hasTextConnector() : Boolean
      {
         return _SafeStr_7685 != null;
      }
      
      public function get textConnector() : _SafeCls_481
      {
         return _SafeStr_7685;
      }
      
      public function get isStored() : Boolean
      {
         return _SafeStr_6508 < 100;
      }
      
      public function get isPersisted() : Boolean
      {
         return _SafeStr_6508 == _SafeCls_4323._SafeStr_9550 || _SafeStr_6508 == _SafeCls_4323._SafeStr_9570 || _SafeStr_6508 == _SafeCls_4323._SafeStr_10177;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_4323 = "_-N"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4685 = "_-wn"
 * @identifier _SafeStr_5920 = "_-Rf"
 * @identifier _SafeStr_6508 = "_-kG"
 * @identifier _SafeStr_7685 = "_-bJ"
 * @identifier _SafeStr_9014 = "_-1e"
 * @identifier _SafeStr_9224 = "_-Xw"
 * @identifier _SafeStr_9333 = "_-21s"
 * @identifier _SafeStr_9526 = "_-B1M"
 * @identifier _SafeStr_9550 = "_-72c"
 * @identifier _SafeStr_9570 = "_-12e"
 * @identifier _SafeStr_9636 = "_-t12"
 * @identifier _SafeStr_9740 = "_-h10"
 * @identifier _SafeStr_9789 = "_-R1I"
 * @identifier _SafeStr_10075 = "_-52X"
 * @identifier _SafeStr_10088 = "_-i1H"
 * @identifier _SafeStr_10109 = "_-c1L"
 * @identifier _SafeStr_10177 = "_-to"
 */
