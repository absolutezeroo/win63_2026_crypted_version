package com.sulake.habbo.ui.widget.furniture.friendfurni
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.object.data.StringArrayStuffData;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler._SafeCls_2994;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class FriendFurniEngravingWidget extends RoomWidgetBase
   {
      
      private var _stuffId:int = -1;
      
      private var _SafeStr_5500:FriendFurniEngravingView;
      
      public function FriendFurniEngravingWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85)
      {
         super(param1,param2,param3,param4);
         engravingWidgetHandler.widget = this;
      }
      
      public function get stuffId() : int
      {
         return _stuffId;
      }
      
      public function get engravingWidgetHandler() : _SafeCls_2994
      {
         return _SafeStr_4574 as _SafeCls_2994;
      }
      
      public function open(param1:int, param2:int, param3:StringArrayStuffData) : void
      {
         close(_stuffId);
         _stuffId = param1;
         switch(param2)
         {
            case 0:
               _SafeStr_5500 = new LoveLockEngravingView(this,param3);
               break;
            case 3:
               _SafeStr_5500 = new WildWestEngravingView(this,param3);
               break;
            case 4:
               _SafeStr_5500 = new HabboweenEngravingView(this,param3);
         }
         _SafeStr_5500.open();
      }
      
      public function close(param1:int) : void
      {
         if(param1 == _stuffId && _SafeStr_5500)
         {
            _SafeStr_5500.dispose();
            _SafeStr_5500 = null;
            _stuffId = -1;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_2994 = "_-n16"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_5500 = "_-21u"
 */
