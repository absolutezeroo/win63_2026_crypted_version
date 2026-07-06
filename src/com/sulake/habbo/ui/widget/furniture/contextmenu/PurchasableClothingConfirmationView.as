package com.sulake.habbo.ui.widget.furniture.contextmenu
{
   import _SafePkg_3022._SafeCls_3021;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   import com.sulake.room.object.IRoomObject;
   
   public class PurchasableClothingConfirmationView implements _SafeCls_47
   {
      
      private static const PRODUCT_PAGE_UKNOWN:int = -1;
      
      private static const PRODUCT_PAGE_CLOTHING:int = 0;
      
      private static const _SafeStr_10490:String = "header_button_close";
      
      private static const _SafeStr_10579:String = "save_button";
      
      private static const _SafeStr_10615:String = "cancel_text";
      
      private static const _SafeStr_10470:String = "ok_button";
      
      private static const _SafeStr_11500:String = "avatar_preview";
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _SafeStr_4549:FurnitureContextMenuWidget;
      
      private var _windowManager:_SafeCls_63;
      
      private var _assets:_SafeCls_76;
      
      private var _SafeStr_7216:int = -1;
      
      private var _SafeStr_5194:_SafeCls_2302;
      
      private var _newFigureString:String;
      
      public function PurchasableClothingConfirmationView(param1:FurnitureContextMenuWidget)
      {
         super();
         _SafeStr_4549 = param1;
         _windowManager = param1.windowManager;
         _assets = _SafeStr_4549.assets;
      }
      
      public function dispose() : void
      {
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function open(param1:int) : void
      {
         var _loc7_:Array = null;
         var _loc5_:int = _SafeStr_4549.handler.roomSession.roomId;
         var _loc6_:IRoomObject = _SafeStr_4549.handler.roomEngine.getRoomObject(_loc5_,param1,10);
         if(_loc6_ != null)
         {
            _SafeStr_5194 = _SafeStr_4549.handler.getFurniData(_loc6_);
            _SafeStr_7216 = _loc6_.getId();
            var _loc3_:int = -1;
            var _loc2_:Vector.<int> = new Vector.<int>(0);
            switch(_SafeStr_5194.category - 23)
            {
               case 0:
                  _loc3_ = 0;
                  _loc7_ = _SafeStr_5194.customParams.split(",");
                  var _loc9_:int = 0;
                  var _loc8_:Array = _loc7_;
                  while(§§hasnext(_loc8_,_loc9_))
                  {
                     var _loc4_:String = §§nextvalue(_loc9_,_loc8_);
                     if(_SafeStr_4549.handler.container.avatarRenderManager.isValidFigureSetForGender(parseInt(_loc4_),_SafeStr_4549.handler.container.sessionDataManager.gender))
                     {
                        _loc2_.push(parseInt(_loc4_));
                     }
                  }
                  break;
               default:
                  _SafeCls_51.log("[PurchasableClothingConfirmationView.open()] Unsupported furniture category: " + _SafeStr_5194.category);
            }
            _newFigureString = _SafeStr_4549.handler.container.avatarRenderManager.getFigureStringWithFigureIds(_SafeStr_4549.handler.container.sessionDataManager.figure,_SafeStr_4549.handler.container.sessionDataManager.gender,_loc2_);
            if(_SafeStr_4549.handler.container.inventory.hasBoundFigureSetFurniture(_SafeStr_5194.className))
            {
               _SafeStr_4549.handler.container.connection.send(new _SafeCls_3021(_newFigureString,_SafeStr_4549.handler.container.sessionDataManager.gender));
            }
            else
            {
               setWindowContent(_loc3_);
               _window.visible = true;
            }
            return;
         }
      }
      
      private function setWindowContent(param1:int) : void
      {
         var _loc3_:String = null;
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.title.bind_clothing","name",_SafeStr_5194.localizedName);
         if(!_window)
         {
            _loc3_ = "use_product_widget_frame_plant_seed_xml";
            _window = _windowManager.buildFromXML(_assets.getAssetByName(_loc3_).content as XML) as _SafeCls_1828;
            addClickListener("header_button_close");
            _window.center();
         }
         _window.caption = "${useproduct.widget.title.bind_clothing}";
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.text.bind_clothing","productName",_SafeStr_5194.localizedName);
         var _loc2_:_SafeCls_2110 = _window as _SafeCls_2110;
         _loc2_.content.removeChildAt(0);
         var _loc4_:_SafeCls_1828 = createWindow(param1);
         _loc2_.content.addChild(_loc4_);
         switch(param1)
         {
            case 0:
               addClickListener("save_button");
               addClickListener("cancel_text");
               refreshAvatar();
               _window.invalidate();
               return;
            default:
               throw new Error("Invalid type for use product confirmation content apply: " + param1);
         }
      }
      
      private function createWindow(param1:int) : _SafeCls_1828
      {
         var _loc2_:_SafeCls_1742 = null;
         var _loc3_:* = null;
         switch(param1)
         {
            case 0:
               _loc2_ = _assets.getAssetByName("use_product_controller_purchasable_clothing_xml");
               return _windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_1828;
            default:
               throw new Error("Invalid type for view content creation: " + param1);
         }
      }
      
      private function refreshAvatar() : void
      {
         var _loc1_:_SafeCls_2270 = _SafeCls_2270(_window.findChildByName("avatar_preview"));
         var _loc2_:_SafeCls_2592 = _SafeCls_2592(_loc1_.widget);
         _loc2_.figure = _newFigureString;
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            _window.visible = false;
         }
      }
      
      private function addClickListener(param1:String) : void
      {
         _window.findChildByName(param1).addEventListener("WME_CLICK",onMouseClick);
      }
      
      private function onMouseClick(param1:WindowMouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "header_button_close":
            case "cancel_text":
            case "ok_button":
               close();
               break;
            case "save_button":
               _SafeStr_4549.handler.redeemPurchasableClothing(_SafeStr_7216,_SafeStr_5194.className,_newFigureString,_SafeStr_4549.handler.container.sessionDataManager.gender);
               close();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_3021 = "_-Z28"
 * @identifier _SafePkg_3022 = "_-O2w"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_5194 = "_-pp"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_7216 = "_-H21"
 * @identifier _SafeStr_10470 = "_-Dk"
 * @identifier _SafeStr_10490 = "_-a1l"
 * @identifier _SafeStr_10579 = "_-JT"
 * @identifier _SafeStr_10615 = "_-H25"
 * @identifier _SafeStr_11500 = "_-729"
 */
