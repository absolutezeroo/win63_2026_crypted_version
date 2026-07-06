package _SafePkg_1716
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3518
   {
      
      protected var _SafeStr_4872:int;
      
      protected var _SafeStr_7608:String;
      
      protected var _SafeStr_4778:int;
      
      protected var _SafeStr_5263:String;
      
      protected var _description:String;
      
      protected var _SafeStr_4899:String;
      
      protected var _SafeStr_7547:String;
      
      protected var _productCode:String;
      
      protected var _SafeStr_6454:int;
      
      protected var _expirationTime:uint;
      
      protected var _SafeStr_6678:int;
      
      protected var _SafeStr_6823:int;
      
      protected var _SafeStr_7308:int;
      
      protected var _SafeStr_6647:Vector.<String>;
      
      protected var _SafeStr_7563:int;
      
      public function _SafeCls_3518(param1:_SafeCls_3518 = null)
      {
         super();
         if(param1 != null)
         {
            _SafeStr_4872 = param1.id;
            _SafeStr_7608 = param1.identifier;
            _SafeStr_4778 = param1.type;
            _SafeStr_5263 = param1.title;
            _description = param1.description;
            _SafeStr_4899 = param1.imageUrl;
            _SafeStr_7547 = param1.iconImageUrl;
            _productCode = param1.productCode;
            _SafeStr_6454 = param1.purchaseLimit;
            _expirationTime = param1.expirationTime;
            _SafeStr_6678 = param1.priceInCredits;
            _SafeStr_6823 = param1.priceInActivityPoints;
            _SafeStr_7308 = param1.activityPointType;
            _SafeStr_6647 = param1.subProductCodes;
            _SafeStr_7563 = param1.trackingState;
         }
      }
      
      public function parse(param1:IMessageDataWrapper) : _SafeCls_3518
      {
         var _loc3_:int = 0;
         _SafeStr_7563 = param1.readInteger();
         _SafeStr_4872 = param1.readInteger();
         _SafeStr_7608 = param1.readString();
         _productCode = param1.readString();
         _SafeStr_6678 = param1.readInteger();
         _SafeStr_6823 = param1.readInteger();
         _SafeStr_7308 = param1.readInteger();
         _SafeStr_6454 = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _expirationTime = _loc2_ > 0 ? _loc2_ * 1000 + getTimer() : 0;
         _SafeStr_5263 = param1.readString();
         _description = param1.readString();
         _SafeStr_4899 = param1.readString();
         _SafeStr_7547 = param1.readString();
         _SafeStr_4778 = param1.readInteger();
         _SafeStr_6647 = new Vector.<String>(0);
         var _loc4_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _SafeStr_6647.push(param1.readString());
            _loc3_++;
         }
         return this;
      }
      
      public function purchased(param1:int) : void
      {
         _SafeStr_6454 -= param1;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get identifier() : String
      {
         return _SafeStr_7608;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get title() : String
      {
         return _SafeStr_5263;
      }
      
      public function get description() : String
      {
         return _description;
      }
      
      public function get imageUrl() : String
      {
         return _SafeStr_4899;
      }
      
      public function get iconImageUrl() : String
      {
         return _SafeStr_7547;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get purchaseLimit() : int
      {
         return _SafeStr_6454;
      }
      
      public function get expirationTime() : int
      {
         return _expirationTime;
      }
      
      public function get priceInCredits() : int
      {
         return _SafeStr_6678;
      }
      
      public function get priceInActivityPoints() : int
      {
         return _SafeStr_6823;
      }
      
      public function get activityPointType() : int
      {
         return _SafeStr_7308;
      }
      
      public function get subProductCodes() : Vector.<String>
      {
         return _SafeStr_6647;
      }
      
      public function get trackingState() : int
      {
         return _SafeStr_7563;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3518 = "_-Y1z"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4899 = "_-D11"
 * @identifier _SafeStr_5263 = "_-41i"
 * @identifier _SafeStr_6454 = "_-b19"
 * @identifier _SafeStr_6647 = "_-02r"
 * @identifier _SafeStr_6678 = "_-W1j"
 * @identifier _SafeStr_6823 = "_-E1y"
 * @identifier _SafeStr_7308 = "_-PJ"
 * @identifier _SafeStr_7547 = "_-gA"
 * @identifier _SafeStr_7563 = "_-H2Y"
 * @identifier _SafeStr_7608 = "_-626"
 */
