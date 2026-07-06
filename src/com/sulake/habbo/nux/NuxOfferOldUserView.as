package com.sulake.habbo.nux
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class NuxOfferOldUserView
   {
      
      private var _frame:_SafeCls_2110;
      
      private var _SafeStr_4617:HabboNuxDialogs;
      
      public function NuxOfferOldUserView(param1:HabboNuxDialogs)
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
         var _loc2_:XmlAsset = _SafeStr_4617.assets.getAssetByName("nux_offer_old_user_xml") as XmlAsset;
         _frame = _SafeStr_4617.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_2110;
         if(_frame == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _frame.center();
         var _loc1_:_SafeCls_1728 = _frame.findChildByTag("close");
         if(_loc1_)
         {
            _loc1_.visible = false;
         }
         _loc1_ = _frame.findChildByName("btnSkip");
         _loc1_.addEventListener("WME_CLICK",onReject);
         _loc1_ = _frame.findChildByName("btnGo");
         _loc1_.addEventListener("WME_CLICK",onVerify);
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hide();
      }
      
      private function onVerify(param1:WindowMouseEvent) : void
      {
         _SafeStr_4617.onVerify();
         hide();
      }
      
      private function onReject(param1:WindowMouseEvent) : void
      {
         _SafeStr_4617.onReject();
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
