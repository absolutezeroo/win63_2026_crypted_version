package _SafePkg_2623
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2628
   {
      
      private var _SafeStr_4872:String;
      
      private var _theme:String;
      
      private var _SafeStr_6600:int;
      
      private var _hasPremiumConfig:Boolean;
      
      private var _SafeStr_9545:Number;
      
      private var _SafeStr_9613:int;
      
      private var _SafeStr_9246:int;
      
      private var _SafeStr_8836:int;
      
      private var _SafeStr_7937:Boolean;
      
      private var _SafeStr_4819:Boolean;
      
      private var _SafeStr_8244:Boolean;
      
      private var _SafeStr_5990:Vector.<_SafeCls_4299>;
      
      private var _prizes:Vector.<_SafeCls_4204>;
      
      public function _SafeCls_2628(param1:IMessageDataWrapper)
      {
         var _loc4_:int = 0;
         super();
         _SafeStr_4872 = param1.readString();
         _theme = param1.readString();
         _SafeStr_6600 = param1.readInteger();
         _hasPremiumConfig = param1.readBoolean();
         if(_hasPremiumConfig)
         {
            _SafeStr_9545 = param1.readDouble();
            _SafeStr_9613 = param1.readInteger();
            _SafeStr_9246 = param1.readInteger();
            _SafeStr_8836 = param1.readInteger();
         }
         _SafeStr_7937 = param1.readBoolean();
         _SafeStr_4819 = param1.readBoolean();
         _SafeStr_8244 = param1.readBoolean();
         _SafeStr_5990 = new Vector.<_SafeCls_4299>();
         var _loc2_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _SafeStr_5990.push(new _SafeCls_4299(param1));
            _loc4_++;
         }
         _prizes = new Vector.<_SafeCls_4204>();
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _prizes.push(new _SafeCls_4204(param1));
            _loc4_++;
         }
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get theme() : String
      {
         return _theme;
      }
      
      public function get points() : int
      {
         return _SafeStr_6600;
      }
      
      public function get hasPremiumConfig() : Boolean
      {
         return _hasPremiumConfig;
      }
      
      public function get taskPointsBoost() : Number
      {
         return _SafeStr_9545;
      }
      
      public function get instantPoints() : int
      {
         return _SafeStr_9613;
      }
      
      public function get costDiamonds() : int
      {
         return _SafeStr_9246;
      }
      
      public function get costCredits() : int
      {
         return _SafeStr_8836;
      }
      
      public function get premium() : Boolean
      {
         return _SafeStr_7937;
      }
      
      public function get complete() : Boolean
      {
         return _SafeStr_4819;
      }
      
      public function get premiumComplete() : Boolean
      {
         return _SafeStr_8244;
      }
      
      public function get tasks() : Vector.<_SafeCls_4299>
      {
         return _SafeStr_5990;
      }
      
      public function get prizes() : Vector.<_SafeCls_4204>
      {
         return _prizes;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2628 = "_-A1g"
 * @identifier _SafeCls_4204 = "_-O2R"
 * @identifier _SafeCls_4299 = "_-x0"
 * @identifier _SafePkg_2623 = "_-Mx"
 * @identifier _SafeStr_4819 = "_-T1C"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5990 = "_-4L"
 * @identifier _SafeStr_6600 = "_-02k"
 * @identifier _SafeStr_7937 = "_-a2T"
 * @identifier _SafeStr_8244 = "_-2y"
 * @identifier _SafeStr_8836 = "_-V2N"
 * @identifier _SafeStr_9246 = "_-d1H"
 * @identifier _SafeStr_9545 = "_-rF"
 * @identifier _SafeStr_9613 = "_-ke"
 */
