package _SafePkg_1716
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3551
   {
      
      private var _SafeStr_5208:Boolean;
      
      private var _icon:int;
      
      private var _SafeStr_7494:int;
      
      private var _pageName:String;
      
      private var _localization:String;
      
      private var _children:Vector.<_SafeCls_3551>;
      
      private var _offerIds:Vector.<int>;
      
      public function _SafeCls_3551(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         super();
         _SafeStr_5208 = param1.readBoolean();
         _icon = param1.readInteger();
         _SafeStr_7494 = param1.readInteger();
         _pageName = param1.readString();
         _localization = param1.readString();
         _offerIds = new Vector.<int>(0);
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _offerIds.push(param1.readInteger());
            _loc3_++;
         }
         _children = new Vector.<_SafeCls_3551>(0);
         var _loc4_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _children.push(new _SafeCls_3551(param1));
            _loc3_++;
         }
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_5208;
      }
      
      public function get icon() : int
      {
         return _icon;
      }
      
      public function get pageId() : int
      {
         return _SafeStr_7494;
      }
      
      public function get pageName() : String
      {
         return _pageName;
      }
      
      public function get localization() : String
      {
         return _localization;
      }
      
      public function get children() : Vector.<_SafeCls_3551>
      {
         return _children;
      }
      
      public function get offerIds() : Vector.<int>
      {
         return _offerIds;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3551 = "_-7g"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_5208 = "_-ze"
 * @identifier _SafeStr_7494 = "_-N2s"
 */
