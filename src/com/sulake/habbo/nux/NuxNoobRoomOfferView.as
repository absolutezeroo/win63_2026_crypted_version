package com.sulake.habbo.nux
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class NuxNoobRoomOfferView
   {
      
      private var _frame:_SafeCls_2110;
      
      private var _SafeStr_4617:HabboNuxDialogs;
      
      public function NuxNoobRoomOfferView(param1:HabboNuxDialogs)
      {
         super();
         _SafeStr_4617 = param1;
         show();
      }
      
      public function dispose() : void
      {
         if(_frame)
         {
            _frame.dispose();
            _frame = null;
         }
         _SafeStr_4617 = null;
      }
      
      private function hide() : void
      {
         if(_SafeStr_4617)
         {
            _SafeStr_4617.destroyNuxOfferView();
         }
      }
      
      private function show() : void
      {
         if(_frame != null)
         {
            return;
         }
         var _loc3_:XmlAsset = _SafeStr_4617.assets.getAssetByName("nux_noob_room_offer_xml") as XmlAsset;
         _frame = _SafeStr_4617.windowManager.buildFromXML(_loc3_.content as XML) as _SafeCls_2110;
         if(_frame == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         var _temp_2:* = _frame;
         _frame.y = 20;
         _temp_2.x = 20;
         var _loc1_:_SafeCls_1728 = _frame.findChildByName("btnGo");
         if(_loc1_)
         {
            _loc1_.addEventListener("WME_CLICK",onGo);
         }
         var _loc2_:_SafeCls_1728 = _frame.findChildByTag("close");
         if(_loc2_)
         {
            _loc2_.addEventListener("WME_CLICK",onClose);
         }
      }
      
      private function onGo(param1:WindowMouseEvent) : void
      {
         _SafeStr_4617.context.createLinkEvent("navigator/goto/predefined_noob_lobby");
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         _SafeStr_4617.destroyNoobRoomOfferView();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_4617 = "_-Q15"
 */
