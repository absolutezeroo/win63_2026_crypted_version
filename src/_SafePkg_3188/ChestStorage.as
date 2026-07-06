package _SafePkg_3188
{
   import _SafePkg_2184._SafeCls_4400;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.room.IStuffData;
   
   public class ChestStorage implements _SafeCls_4229
   {
      
      public static var _SafeStr_10876:int = 0;
      
      public static var _SafeStr_10614:int = 1;
      
      public static var _SafeStr_10521:int = 2;
      
      public static var _SafeStr_10806:int = 3;
      
      private var _SafeStr_6923:int;
      
      private var _SafeStr_9621:int;
      
      private var _SafeStr_9814:Number;
      
      private var _SafeStr_4778:ChestItemType;
      
      private var _SafeStr_8165:Boolean;
      
      private var _SafeStr_9306:int;
      
      private var _SafeStr_6565:IStuffData;
      
      private var _SafeStr_7590:int;
      
      public function ChestStorage(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_6923 = param1.readInteger();
         _SafeStr_9621 = param1.readInteger();
         _SafeStr_9814 = param1.readLong();
         _SafeStr_4778 = ChestItemType.readFromMessage(param1);
         _SafeStr_8165 = param1.readBoolean();
         _SafeStr_9306 = param1.readInteger();
         _SafeStr_6565 = _SafeCls_4400.parseStuffData(param1);
         if(!_SafeStr_4778.isWallItem)
         {
            _SafeStr_7590 = param1.readInteger();
         }
      }
      
      public function get inventoryId() : int
      {
         return _SafeStr_6923;
      }
      
      public function get lockState() : int
      {
         return _SafeStr_9621;
      }
      
      public function get transactionId() : Number
      {
         return _SafeStr_9814;
      }
      
      public function get type() : ChestItemType
      {
         return _SafeStr_4778;
      }
      
      public function get groupable() : Boolean
      {
         return _SafeStr_8165;
      }
      
      public function get specialType() : int
      {
         return _SafeStr_9306;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_6565;
      }
      
      public function get extra() : int
      {
         return _SafeStr_7590;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4229 = "_-Z2k"
 * @identifier _SafeCls_4400 = "_-S25"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_6565 = "_-C1q"
 * @identifier _SafeStr_6923 = "_-516"
 * @identifier _SafeStr_7590 = "_-h1q"
 * @identifier _SafeStr_8165 = "_-kk"
 * @identifier _SafeStr_9306 = "_-z1L"
 * @identifier _SafeStr_9621 = "_-qt"
 * @identifier _SafeStr_9814 = "_-E1F"
 * @identifier _SafeStr_10521 = "_-C1R"
 * @identifier _SafeStr_10614 = "_-R1U"
 * @identifier _SafeStr_10806 = "_-Z2Q"
 * @identifier _SafeStr_10876 = "_-r11"
 */
