package com.sulake.habbo.ui.widget.furniture.contextmenu
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetUseProductMessage;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   
   public class MonsterPlantSeedConfirmationView implements _SafeCls_47, _SafeCls_1739
   {
      
      private static const PRODUCT_PAGE_UKNOWN:int = -1;
      
      private static const PRODUCT_PAGE_SEED:int = 0;
      
      private static const _SafeStr_10490:String = "header_button_close";
      
      private static const _SafeStr_10579:String = "save_button";
      
      private static const _SafeStr_10615:String = "cancel_text";
      
      private static const _SafeStr_10470:String = "ok_button";
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _SafeStr_4549:FurnitureContextMenuWidget;
      
      private var _windowManager:_SafeCls_63;
      
      private var _assets:_SafeCls_76;
      
      private var _SafeStr_7216:int = -1;
      
      private var _SafeStr_7581:int;
      
      private var _SafeStr_5194:_SafeCls_2302;
      
      public function MonsterPlantSeedConfirmationView(param1:FurnitureContextMenuWidget)
      {
         super();
         _SafeStr_4549 = param1;
         _windowManager = param1.windowManager;
         _assets = _SafeStr_4549.assets;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_5769 = true;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_5194 = null;
      }
      
      public function open(param1:int) : void
      {
         var _loc3_:int = _SafeStr_4549.handler.roomSession.roomId;
         var _loc4_:IRoomObject = _SafeStr_4549.handler.roomEngine.getRoomObject(_loc3_,param1,10);
         if(_loc4_ != null)
         {
            _SafeStr_5194 = _SafeStr_4549.handler.getFurniData(_loc4_);
            _SafeStr_7216 = _loc4_.getId();
         }
         var _loc2_:int = -1;
         switch(_SafeStr_5194.category - 19)
         {
            case 0:
               _loc2_ = 0;
               break;
            default:
               _SafeCls_51.log("[PlantSeedConfirmationView.open()] Unsupported furniture category: " + _SafeStr_5194.category);
         }
         setWindowContent(_loc2_);
         _window.visible = true;
      }
      
      private function setWindowContent(param1:int) : void
      {
         var _loc4_:String = null;
         var _loc3_:BitmapData = new BitmapData(10,10);
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.title.plant_seed","name",_SafeStr_5194.localizedName);
         if(!_window)
         {
            _loc4_ = "use_product_widget_frame_plant_seed_xml";
            _window = _windowManager.buildFromXML(_assets.getAssetByName(_loc4_).content as XML) as _SafeCls_1828;
            addClickListener("header_button_close");
            _window.center();
         }
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.text.plant_seed","productName",_SafeStr_5194.localizedName);
         var _loc2_:_SafeCls_2110 = _window as _SafeCls_2110;
         _loc2_.content.removeChildAt(0);
         var _loc5_:_SafeCls_1828 = createWindow(param1);
         _loc2_.content.addChild(_loc5_);
         switch(param1)
         {
            case 0:
               addClickListener("save_button");
               addClickListener("cancel_text");
               _loc3_ = resolvePreviewImage(_SafeStr_5194);
               updatePreviewImage(_loc3_);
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
               _loc2_ = _assets.getAssetByName("use_product_controller_plant_seed_xml");
               return _windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_1828;
            default:
               throw new Error("Invalid type for view content creation: " + param1);
         }
      }
      
      private function resolvePreviewImage(param1:_SafeCls_2302) : BitmapData
      {
         var _loc3_:_SafeCls_2163 = null;
         var _loc4_:BitmapData = null;
         if(!param1)
         {
            return null;
         }
         var _loc2_:Array = param1.customParams.split(" ");
         switch(param1.category - 19)
         {
            case 0:
               _loc3_ = _SafeStr_4549.handler.roomEngine.getFurnitureImage(_SafeStr_5194.id,new Vector3d(90,0,0),64,this,0,"",-1,-1,null);
               break;
            default:
               _SafeCls_51.log("[PlantSeedConfirmationView] Unsupported furniture category: " + param1.category);
         }
         if(_loc3_ != null)
         {
            _SafeStr_7581 = _loc3_.id;
            _loc4_ = _loc3_.data;
         }
         return _loc4_;
      }
      
      private function updatePreviewImage(param1:BitmapData) : void
      {
         if(!_window || !param1)
         {
            return;
         }
         setPreviewImage("preview_image_bg");
         setPreviewImage("preview_image");
      }
      
      private function setPreviewImage(param1:String) : void
      {
         if(!_window)
         {
            return;
         }
         var _loc2_:_SafeCls_2133 = _window.findChildByName(param1) as _SafeCls_2133;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:BitmapDataAsset = _assets.getAssetByName(_loc2_.bitmapAssetName) as BitmapDataAsset;
         if(_loc3_ == null)
         {
            return;
         }
         _loc2_.disposesBitmap = false;
         _loc2_.bitmap = _loc3_.content as BitmapData;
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
         var _loc2_:RoomWidgetMessage = null;
         switch(param1.target.name)
         {
            case "header_button_close":
            case "cancel_text":
            case "ok_button":
               close();
               break;
            case "save_button":
               _loc2_ = new RoomWidgetUseProductMessage("RWUPM_MONSTERPLANT_SEED",_SafeStr_7216);
               close();
         }
         if(_loc2_)
         {
            _SafeStr_4549.messageListener.processWidgetMessage(_loc2_);
         }
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_7581 == param1)
         {
            updatePreviewImage(param2);
            _SafeStr_7581 = 0;
         }
      }
      
      public function imageFailed(param1:int) : void
      {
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
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_5194 = "_-pp"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_7216 = "_-H21"
 * @identifier _SafeStr_7581 = "_-zg"
 * @identifier _SafeStr_10470 = "_-Dk"
 * @identifier _SafeStr_10490 = "_-a1l"
 * @identifier _SafeStr_10579 = "_-JT"
 * @identifier _SafeStr_10615 = "_-H25"
 */
