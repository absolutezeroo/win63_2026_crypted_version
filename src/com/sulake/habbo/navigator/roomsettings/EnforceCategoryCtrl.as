package com.sulake.habbo.navigator.roomsettings
{
   import _SafePkg_2789._SafeCls_2788;
   import _SafePkg_2008._SafeCls_3308;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.navigator._SafeCls_94;
   import com.sulake.habbo.window.utils.IModalDialog;
   
   public class EnforceCategoryCtrl
   {
      
      private var _navigator:_SafeCls_94;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_4929:IModalDialog;
      
      private var _SafeStr_7454:int = 0;
      
      private var _SafeStr_9222:int = 0;
      
      private var _visibleAndSelectableCategories:Array = [];
      
      public function EnforceCategoryCtrl(param1:_SafeCls_94)
      {
         super();
         _navigator = param1;
      }
      
      public function show(param1:int) : void
      {
         close();
         _SafeStr_4929 = _navigator.windowManager.buildModalDialogFromXML(_navigator.assets.getAssetByName("enforce_category_xml").content as XML);
         _window = _SafeStr_4929.rootWindow as _SafeCls_2110;
         _window.procedure = windowProcedure;
         _window.center();
         _window.findChildByName("header_button_close").visible = false;
         var _loc2_:_SafeCls_2308 = _window.findChildByName("trade_mode") as _SafeCls_2308;
         var _loc5_:Array = [];
         _loc5_.push("${navigator.roomsettings.trade_not_allowed}");
         _loc5_.push("${navigator.roomsettings.trade_not_with_Controller}");
         _loc5_.push("${navigator.roomsettings.trade_allowed}");
         _loc2_.populate(_loc5_);
         _loc2_.selection = 0;
         var _loc6_:_SafeCls_2308 = _window.findChildByName("category") as _SafeCls_2308;
         _visibleAndSelectableCategories = [];
         for each(var _loc7_ in _navigator.data.visibleCategories)
         {
            if(!_loc7_.automatic && (!_loc7_.staffOnly || _loc7_.staffOnly && _navigator.sessionData.hasSecurity(7)))
            {
               _visibleAndSelectableCategories.push(_loc7_);
            }
         }
         var _loc3_:Array = [];
         for each(var _loc4_ in _visibleAndSelectableCategories)
         {
            _loc3_.push(_loc4_.visibleName);
         }
         _loc6_.populate(_loc3_);
         _loc6_.selection = 0;
      }
      
      private function close() : void
      {
         if(_SafeStr_4929 && _window)
         {
            _SafeStr_4929.dispose();
            _SafeStr_4929 = null;
            _window = null;
         }
      }
      
      private function windowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:int = 0;
         if(param1.type == "WME_CLICK")
         {
            var _loc4_:String = param2.name;
            if("ok" === _loc4_)
            {
               _loc3_ = int(_SafeCls_3308(_visibleAndSelectableCategories[Math.max(0,_SafeStr_7454)]).nodeId);
               _navigator.communication.connection.send(new _SafeCls_2788(_navigator.data.currentRoomId,_loc3_,_SafeStr_9222));
               close();
            }
         }
         else if(param1.type == "WE_SELECTED")
         {
            switch(param2.name)
            {
               case "category":
                  _SafeStr_7454 = _SafeCls_2308(param2).selection;
                  break;
               case "trade_mode":
                  _SafeStr_9222 = _SafeCls_2308(param2).selection;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_94 = "_-nZ"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_2788 = "_-ED"
 * @identifier _SafeCls_3308 = "_-P2p"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2789 = "_-F1T"
 * @identifier _SafeStr_4929 = "_-T1i"
 * @identifier _SafeStr_7454 = "_-JK"
 * @identifier _SafeStr_9222 = "_-91I"
 */
