package com.sulake.habbo.toolbar.extensions
{
   import _SafePkg_2037._SafeCls_3105;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.localization._SafeCls_84;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_3041;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import com.sulake.habbo.toolbar.IExtensionView;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.IEventDispatcher;
   
   public class CitizenshipVipQuestsPromoExtension
   {
      
      private var _windowManager:_SafeCls_63;
      
      private var _assets:_SafeCls_76;
      
      private var _SafeStr_4546:IEventDispatcher;
      
      private var _localization:_SafeCls_84;
      
      private var _SafeStr_4568:IConnection;
      
      private var _SafeStr_4985:IExtensionView;
      
      private var _SafeStr_4550:_SafeCls_2254;
      
      private var _disposed:Boolean = false;
      
      private var _expanded:Boolean = true;
      
      private var _SafeStr_9118:int = 216;
      
      private var _vipQuestsCampaignName:String;
      
      private var _SafeStr_6878:IMessageEvent = null;
      
      public function CitizenshipVipQuestsPromoExtension(param1:HabboToolbar, param2:_SafeCls_63, param3:_SafeCls_76, param4:IEventDispatcher, param5:_SafeCls_84, param6:IConnection)
      {
         super();
         _windowManager = param2;
         _assets = param3;
         _SafeStr_4546 = param4;
         _localization = param5;
         _SafeStr_4568 = param6;
         _SafeStr_4985 = param1.extensionView;
         _SafeStr_6878 = new _SafeCls_3105(onCitizenshipQuestPromoEnabled);
         _SafeStr_4568.addMessageEvent(_SafeStr_6878);
         _vipQuestsCampaignName = param1.getProperty("citizenship.vip.tutorial.quest.campaign.name");
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_4568 && _SafeStr_6878)
         {
            _SafeStr_4568.removeMessageEvent(_SafeStr_6878);
            _SafeStr_6878 = null;
         }
         destroyWindow();
         _localization = null;
         _assets = null;
         _SafeStr_4546 = null;
         _windowManager = null;
         _SafeStr_4568 = null;
         _SafeStr_4985 = null;
         _disposed = true;
      }
      
      private function createWindow() : _SafeCls_2254
      {
         var _loc1_:_SafeCls_2254 = null;
         var _loc2_:_SafeCls_1742 = _assets.getAssetByName("vip_quests_promo_xml");
         if(_loc2_)
         {
            _loc1_ = _windowManager.buildFromXML(_loc2_.content as XML,1) as _SafeCls_2254;
            if(_loc1_)
            {
               _SafeCls_2013(_loc1_.findChildByName("quests_button").addEventListener("WME_CLICK",onButtonClicked));
               IRegionWindow(_loc1_.findChildByName("minimize_region")).addEventListener("WME_CLICK",onMinMax);
               IRegionWindow(_loc1_.findChildByName("maximize_region")).addEventListener("WME_CLICK",onMinMax);
               _SafeStr_9118 = _loc1_.height;
            }
         }
         return _loc1_;
      }
      
      private function destroyWindow() : void
      {
         if(_SafeStr_4985)
         {
            _SafeStr_4985.detachExtension("vip_quests");
         }
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4568)
         {
            _SafeStr_4568.send(new _SafeCls_3041(_vipQuestsCampaignName));
         }
         destroyWindow();
      }
      
      private function onMinMax(param1:WindowMouseEvent) : void
      {
         _expanded = !_expanded;
         assignState();
      }
      
      private function assignState() : void
      {
         IItemListWindow(_SafeStr_4550.findChildByName("content_itemlist")).visible = _expanded;
         IStaticBitmapWrapperWindow(_SafeStr_4550.findChildByName("promo_img")).visible = _expanded;
         _SafeStr_4550.height = _expanded ? _SafeStr_9118 : 33;
      }
      
      private function onCitizenshipQuestPromoEnabled(param1:IMessageEvent) : void
      {
         if(_SafeStr_4550 == null)
         {
            _SafeStr_4550 = createWindow();
         }
         assignState();
         _SafeStr_4985.detachExtension("club_promo");
         _SafeStr_4985.attachExtension("vip_quests",_SafeStr_4550,10);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_84 = "_-F0"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_3041 = "_-n1o"
 * @identifier _SafeCls_3105 = "_-v1E"
 * @identifier _SafePkg_2037 = "_-02n"
 * @identifier _SafeStr_4546 = "_-1"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_4985 = "_-a2n"
 * @identifier _SafeStr_6878 = "_-R2M"
 * @identifier _SafeStr_9118 = "_-ge"
 */
