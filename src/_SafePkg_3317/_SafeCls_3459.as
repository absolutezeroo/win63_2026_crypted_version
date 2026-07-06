package _SafePkg_3317
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3459
   {
      
      private var _SafeStr_7204:String;
      
      private var _SafeStr_7171:String;
      
      private var _SafeStr_7144:int;
      
      private var _SafeStr_7476:int;
      
      private var _SafeStr_6761:Vector.<int>;
      
      private var _SafeStr_6586:Vector.<int>;
      
      public function _SafeCls_3459()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _SafeStr_7204 = param1.readString();
         _SafeStr_7171 = param1.readString();
         _SafeStr_7144 = param1.readInteger();
         _SafeStr_7476 = param1.readInteger();
         _SafeStr_6761 = new Vector.<int>(0);
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6761.push(param1.readInteger());
            _loc3_++;
         }
         _SafeStr_6586 = new Vector.<int>(0);
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6586.push(param1.readInteger());
            _loc3_++;
         }
         return true;
      }
      
      public function clone() : _SafeCls_3459
      {
         var _loc1_:_SafeCls_3459 = new _SafeCls_3459();
         _loc1_.campaignDays = _SafeStr_7476;
         _loc1_.campaignImage = _SafeStr_7171;
         _loc1_.campaignName = _SafeStr_7204;
         _loc1_.currentDay = _SafeStr_7144;
         _loc1_.missedDays = _SafeStr_6586;
         _loc1_.openedDays = _SafeStr_6761;
         return _loc1_;
      }
      
      public function get campaignName() : String
      {
         return _SafeStr_7204;
      }
      
      public function get campaignImage() : String
      {
         return _SafeStr_7171;
      }
      
      public function get currentDay() : int
      {
         return _SafeStr_7144;
      }
      
      public function get campaignDays() : int
      {
         return _SafeStr_7476;
      }
      
      public function get openedDays() : Vector.<int>
      {
         return _SafeStr_6761;
      }
      
      public function get missedDays() : Vector.<int>
      {
         return _SafeStr_6586;
      }
      
      public function set campaignName(param1:String) : void
      {
         _SafeStr_7204 = param1;
      }
      
      public function set campaignImage(param1:String) : void
      {
         _SafeStr_7171 = param1;
      }
      
      public function set currentDay(param1:int) : void
      {
         _SafeStr_7144 = param1;
      }
      
      public function set campaignDays(param1:int) : void
      {
         _SafeStr_7476 = param1;
      }
      
      public function set openedDays(param1:Vector.<int>) : void
      {
         _SafeStr_6761 = param1;
      }
      
      public function set missedDays(param1:Vector.<int>) : void
      {
         _SafeStr_6586 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3459 = "_-9k"
 * @identifier _SafePkg_3317 = "_-N2E"
 * @identifier _SafeStr_6586 = "_-P1Y"
 * @identifier _SafeStr_6761 = "_-uj"
 * @identifier _SafeStr_7144 = "_-o18"
 * @identifier _SafeStr_7171 = "_-n1b"
 * @identifier _SafeStr_7204 = "_-51K"
 * @identifier _SafeStr_7476 = "_-32O"
 */
