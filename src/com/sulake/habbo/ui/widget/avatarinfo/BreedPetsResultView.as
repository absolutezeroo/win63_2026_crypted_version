package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.inventory._SafeCls_588;
   import com.sulake.habbo.inventory.items._SafeCls_2039;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BreedPetsResultView implements _SafeCls_47, _SafeCls_1739
   {
      
      private static const ELEM_LIST:String = "element_list";
      
      private static const PREVIEW_LIST:String = "preview_list";
      
      private static const PREVIEW_BUTTONLIST:String = "preview_buttonlist";
      
      private static const ELEM_SEED1_ITEMLIST:String = "seed1_itemlist";
      
      private static const ELEM_SEED2_ITEMLIST:String = "seed2_itemlist";
      
      private static const ELEM_SEED1_BUTTONLIST:String = "seed1_buttonlist";
      
      private static const ELEM_SEED2_BUTTONLIST:String = "seed2_buttonlist";
      
      private static const _SafeStr_11720:String = "header_button_close";
      
      private static const _SafeStr_10490:String = "close_button";
      
      private static const _SafeStr_10579:String = "save_button";
      
      private static const ELEM_PLACE_BUTTON1:String = "place_button1";
      
      private static const ELEM_PLACE_BUTTON2:String = "place_button2";
      
      private static const ELEM_PICK_BUTTON1:String = "pick_button1";
      
      private static const ELEM_PICK_BUTTON2:String = "pick_button2";
      
      private static const ELEM_PREVIEW_IMAGE:String = "preview_image";
      
      private static const ELEM_PREVIEW_IMAGE2:String = "preview_image2";
      
      private static const _SafeStr_10797:String = "preview_image_region";
      
      private static const ELEM_PREVIEW_IMAGE_REGION2:String = "preview_image_region2";
      
      private static const ELEM_BUTTON_LIST:String = "button_list";
      
      private static const _SafeStr_11085:String = "description";
      
      private static const _SafeStr_10665:String = "description_sorry";
      
      private static const ELEM_INFO:String = "info";
      
      private static const _SafeStr_11174:String = "info_sorry";
      
      private static const ELEM_INFO_MUTATE1:String = "info_mutate1";
      
      private static const ELEM_INFO_MUTATE2:String = "info_mutate2";
      
      private static const _SafeStr_10470:String = "ok_button";
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _SafeStr_4549:AvatarInfoWidget;
      
      private var _windowManager:_SafeCls_63;
      
      private var _assets:_SafeCls_76;
      
      private var _SafeStr_6216:_SafeCls_481;
      
      private var _SafeStr_4915:BreedPetsResultData;
      
      private var _resultData2:BreedPetsResultData;
      
      private var _SafeStr_6239:Boolean;
      
      public function BreedPetsResultView(param1:AvatarInfoWidget)
      {
         super();
         _SafeStr_4549 = param1;
         _windowManager = param1.windowManager;
         _assets = _SafeStr_4549.assets;
         _SafeStr_6216 = new _SafeCls_481();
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
         if(_SafeStr_6216 != null)
         {
            _SafeStr_6216.dispose();
         }
         _SafeStr_6216 = null;
      }
      
      public function open(param1:BreedPetsResultData, param2:BreedPetsResultData) : void
      {
         _SafeStr_4915 = param1;
         _resultData2 = param2;
         setWindowContent();
         show();
      }
      
      private function resolvePreviewImage(param1:int, param2:String) : BitmapData
      {
         var _loc5_:BitmapData = null;
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_2163 = _SafeStr_4549.handler.container.roomEngine.getFurnitureImage(param1,new Vector3d(90,0,0),64,this,0,null,-1,-1,null);
         if(_loc3_ != null)
         {
            _loc4_ = _loc3_.id;
            if(_loc4_ > 0)
            {
               _SafeStr_6216.add(_loc4_,param2);
            }
            _loc5_ = _loc3_.data;
         }
         return _loc5_;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(disposed)
         {
            return;
         }
         var _loc3_:String = _SafeStr_6216.getValue(param1);
         if(_loc3_ != null)
         {
            updatePreviewImage(param2,_loc3_);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function setWindowContent() : void
      {
         var _loc3_:String = null;
         var _loc1_:_SafeCls_2302 = _SafeStr_4549.handler.container.sessionDataManager.getFloorItemData(_SafeStr_4915.classId);
         var _loc4_:_SafeCls_2302 = _SafeStr_4549.handler.container.sessionDataManager.getFloorItemData(_resultData2.classId);
         _SafeStr_4549.localizations.registerParameter("breedpetsresult.widget.seed1.name","name",_loc1_ != null ? _loc1_.localizedName : "");
         _SafeStr_4549.localizations.registerParameter("breedpetsresult.widget.seed2.name","name",_loc4_ != null ? _loc4_.localizedName : "");
         _SafeStr_4549.localizations.registerParameter("breedpetsresult.widget.seed1.description","name",_SafeStr_4915.userName);
         _SafeStr_4549.localizations.registerParameter("breedpetsresult.widget.seed2.description","name",_resultData2.userName);
         _SafeStr_4549.localizations.registerParameter("breedpetsresult.widget.seed1.raritylevel","level",_SafeStr_4915.rarityLevel.toString());
         _SafeStr_4549.localizations.registerParameter("breedpetsresult.widget.seed2.raritylevel","level",_resultData2.rarityLevel.toString());
         var _loc7_:int = _SafeStr_4549.handler.container.sessionDataManager.userId;
         var _loc5_:Boolean = _SafeStr_4915.userId == _loc7_;
         var _loc6_:Boolean = _resultData2.userId == _loc7_;
         var _loc2_:Boolean = _loc5_ || _loc6_;
         if(!_loc2_)
         {
            _loc3_ = "";
            if(_SafeStr_4915.userName != null && _SafeStr_4915.userName != "")
            {
               _loc3_ = _SafeStr_4915.userName;
            }
            else if(_resultData2.userName != null && _resultData2.userName != "")
            {
               _loc3_ = _resultData2.userName;
            }
            _SafeStr_4549.localization.registerParameter("breedpetsresult.widget.text.sorry","name",_loc3_);
         }
         if(!_window)
         {
            _window = _windowManager.buildFromXML(_assets.getAssetByName("breed_pets_result_xml").content as XML) as _SafeCls_2110;
            addClickListener("header_button_close");
         }
         _window.center();
         _window.visible = true;
         enableElement("seed1_buttonlist",false);
         enableElement("seed2_buttonlist",false);
         enableElement("place_button1",false);
         enableElement("pick_button1",false);
         enableElement("place_button2",false);
         enableElement("pick_button2",false);
         enableElement("close_button",false);
         if(_loc5_)
         {
            enableElement("place_button1",true);
            enableElement("seed1_buttonlist",true);
         }
         if(_loc6_)
         {
            enableElement("place_button2",true);
            enableElement("seed2_buttonlist",true);
         }
         if(_loc2_)
         {
            enableElement("preview_buttonlist",true);
         }
         enableElement("seed2_itemlist",true);
         if(_resultData2.stuffId == -1)
         {
            enableElement("seed2_itemlist",false);
         }
         enableElement("description",true);
         enableElement("info",true);
         enableElement("description_sorry",false);
         enableElement("info",false);
         enableElement("button_list",false);
         enableElement("close_button",false);
         if(!_loc2_)
         {
            enableElement("preview_buttonlist",false);
            enableElement("description",false);
            enableElement("info",false);
            enableElement("save_button",false);
            enableElement("place_button1",false);
            enableElement("pick_button1",false);
            enableElement("place_button2",false);
            enableElement("pick_button2",false);
            enableElement("button_list",true);
            enableElement("description_sorry",true);
            enableElement("info_sorry",true);
            enableElement("close_button",true);
         }
         enableElement("info_mutate1",false);
         enableElement("info_mutate2",false);
         if(_SafeStr_4915.hasMutation)
         {
            enableElement("info_mutate1",true);
         }
         if(_resultData2.hasMutation)
         {
            enableElement("info_mutate2",true);
         }
         addClickListener("save_button");
         addClickListener("header_button_close");
         addClickListener("close_button");
         addClickListener("place_button1");
         addClickListener("place_button2");
         addClickListener("pick_button1");
         addClickListener("pick_button2");
         addClickListener("preview_image_region");
         addClickListener("preview_image_region2");
         var _loc8_:BitmapData = resolvePreviewImage(_loc1_.id,"preview_image");
         updatePreviewImage(_loc8_ ?? new BitmapData(10,10),"preview_image");
         _loc8_ = resolvePreviewImage(_loc1_.id,"preview_image2");
         updatePreviewImage(_loc8_ ?? new BitmapData(10,10),"preview_image2");
         arrangeListItems();
         _window.invalidate();
      }
      
      private function enableElement(param1:String, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_1728 = _window.findChildByName(param1);
         if(_loc3_ != null)
         {
            _loc3_.visible = param2;
         }
      }
      
      private function arrangeListItems() : void
      {
         arrangeListItem("seed1_itemlist");
         arrangeListItem("seed2_itemlist");
         arrangeListItem("seed1_buttonlist");
         arrangeListItem("seed2_buttonlist");
         arrangeListItem("preview_buttonlist");
         arrangeListItem("button_list");
         arrangeListItem("preview_list");
         arrangeListItem("element_list");
         _window.resizeToFitContent();
      }
      
      private function arrangeListItem(param1:String) : void
      {
         var _loc2_:IItemListWindow = _window.findChildByName(param1) as IItemListWindow;
         if(_loc2_ != null)
         {
            _loc2_.arrangeListItems();
         }
      }
      
      private function updatePreviewImage(param1:BitmapData, param2:String) : void
      {
         var _loc5_:BitmapData = null;
         if(!_window || !param1)
         {
            return;
         }
         var _loc6_:_SafeCls_2133 = _window.findChildByName(param2) as _SafeCls_2133;
         _loc6_.bitmap = new BitmapData(_loc6_.width,_loc6_.height);
         var _loc3_:_SafeCls_1742 = _assets.getAssetByName("breed_pets_preview_bg_png") as _SafeCls_1742;
         if(_loc3_)
         {
            _loc5_ = _loc3_.content as BitmapData;
            _loc6_.bitmap.copyPixels(_loc5_,_loc5_.rect,new Point(0,0));
         }
         var _loc4_:Point = new Point((_loc6_.width - param1.width) / 2,(_loc6_.height - param1.height) / 2);
         _loc6_.bitmap.copyPixels(param1,param1.rect,_loc4_,null,null,true);
      }
      
      public function close() : void
      {
         if(_SafeStr_4549)
         {
            _SafeStr_4549.removeBreedPetsResultView(this);
         }
      }
      
      public function show() : void
      {
         _SafeStr_6239 = false;
         if(_window)
         {
            _window.visible = true;
         }
      }
      
      private function hide() : void
      {
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      private function addClickListener(param1:String) : void
      {
         var _loc2_:_SafeCls_1728 = _window.findChildByName(param1);
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onMouseClick);
         }
      }
      
      private function onMouseClick(param1:WindowMouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "header_button_close":
            case "close_button":
               close();
               break;
            case "place_button1":
               _SafeStr_6239 = placeItemToRoom(_SafeStr_4915.stuffId);
               if(_SafeStr_6239)
               {
                  close();
               }
               break;
            case "place_button2":
               _SafeStr_6239 = placeItemToRoom(_resultData2.stuffId);
               if(_SafeStr_6239)
               {
                  close();
               }
               break;
            case "pick_button1":
               pickItemFromRoom(_SafeStr_4915.stuffId);
               break;
            case "pick_button2":
               pickItemFromRoom(_resultData2.stuffId);
               break;
            case "preview_image_region":
               selectItemFromInventoryOrRoom(_SafeStr_4915.stuffId);
               break;
            case "preview_image_region2":
               selectItemFromInventoryOrRoom(_resultData2.stuffId);
               break;
            case "ok_button":
               hide();
               break;
            case "save_button":
               hide();
         }
      }
      
      private function selectItemFromInventoryOrRoom(param1:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:_SafeCls_2039 = findInventoryFloorItemById(param1);
         if(_loc2_ != null)
         {
            _SafeStr_4549.handler.container.inventory.toggleInventoryPage("furni");
            return true;
         }
         var _loc3_:IRoomObject = findRoomObject(param1);
         if(_loc3_ != null)
         {
            _loc4_ = _SafeStr_4549.handler.container.roomSession.roomId;
            _loc5_ = 10;
            _SafeStr_4549.handler.container.roomEngine.selectRoomObject(_loc4_,_loc3_.getId(),_loc5_);
            return true;
         }
         return false;
      }
      
      private function pickItemFromRoom(param1:int) : Boolean
      {
         var _loc2_:IRoomObject = findRoomObject(param1);
         if(_loc2_ != null)
         {
            _SafeStr_4549.handler.container.roomEngine.modifyRoomObject(_loc2_.getId(),10,"OBJECT_PICKUP");
            return true;
         }
         return false;
      }
      
      private function placeItemToRoom(param1:int) : Boolean
      {
         var _loc2_:_SafeCls_2039 = findInventoryFloorItemById(param1);
         return requestSelectedFurniPlacement(_loc2_);
      }
      
      private function findRoomObject(param1:int) : IRoomObject
      {
         var _loc3_:int = _SafeStr_4549.handler.container.roomSession.roomId;
         return _SafeStr_4549.handler.container.roomEngine.getRoomObject(_loc3_,param1,10);
      }
      
      private function findInventoryFloorItemById(param1:int) : _SafeCls_2039
      {
         if(_SafeStr_4549 == null)
         {
            return null;
         }
         var _loc3_:_SafeCls_588 = _SafeStr_4549.handler.container.inventory;
         if(_loc3_ == null)
         {
            return null;
         }
         return _loc3_.getFloorItemById(-param1);
      }
      
      private function requestSelectedFurniPlacement(param1:_SafeCls_2039) : Boolean
      {
         if(param1 == null || _SafeStr_4549 == null)
         {
            return false;
         }
         var _loc3_:_SafeCls_588 = _SafeStr_4549.handler.container.inventory;
         if(_loc3_ == null)
         {
            return false;
         }
         var _loc2_:Boolean = false;
         if(param1.category == 3 || param1.category == 2 || param1.category == 4)
         {
            _loc2_ = false;
         }
         else
         {
            _loc2_ = _loc3_.requestSelectedFurniToMover(param1);
         }
         return _loc2_;
      }
      
      public function roomObjectRemoved(param1:int) : void
      {
         if(_SafeStr_4915 == null || _resultData2 == null)
         {
            return;
         }
         if(_SafeStr_4915.stuffId == param1 || _resultData2.stuffId == param1)
         {
            updatePlacingButtons();
            show();
         }
      }
      
      public function roomObjectAdded(param1:int) : void
      {
         if(_SafeStr_4915 == null || _resultData2 == null)
         {
            return;
         }
         if(_SafeStr_4915.stuffId == param1 || _resultData2.stuffId == param1)
         {
            updatePlacingButtons();
            show();
         }
      }
      
      public function updatePlacingButtons() : void
      {
         updateButtons(_SafeStr_4915,"place_button1","pick_button1");
         updateButtons(_resultData2,"place_button2","pick_button2");
         arrangeListItems();
      }
      
      private function updateButtons(param1:BreedPetsResultData, param2:String, param3:String) : void
      {
         var _loc5_:_SafeCls_2039 = null;
         if(_window == null || param1 == null)
         {
            return;
         }
         var _loc10_:int = _SafeStr_4549.handler.container.sessionDataManager.userId;
         var _loc4_:Boolean = param1.userId == _loc10_;
         var _loc9_:Boolean = false;
         var _loc8_:Boolean = false;
         var _loc7_:IRoomObject = findRoomObject(param1.stuffId);
         if(_loc7_ != null)
         {
            _loc8_ = true;
         }
         if(!_loc8_)
         {
            _loc5_ = findInventoryFloorItemById(param1.stuffId);
            if(_loc5_ != null)
            {
               _loc9_ = true;
            }
         }
         var _loc6_:_SafeCls_1728 = _window.findChildByName(param2);
         var _loc11_:_SafeCls_1728 = _window.findChildByName(param3);
         if(_loc6_ != null)
         {
            _loc6_.visible = false;
            if(_loc4_)
            {
               if(_loc9_)
               {
                  _loc6_.visible = true;
               }
               if(!_loc9_ && !_loc8_)
               {
                  _loc6_.visible = true;
               }
            }
         }
         if(_loc11_ != null)
         {
            _loc11_.visible = false;
            if(_loc4_)
            {
               if(_loc8_)
               {
                  _loc11_.visible = true;
               }
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_588 = "_-X2E"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_2039 = "_-f1N"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4915 = "_-XN"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6216 = "_-K2m"
 * @identifier _SafeStr_6239 = "_-dv"
 * @identifier _SafeStr_10470 = "_-Dk"
 * @identifier _SafeStr_10490 = "_-a1l"
 * @identifier _SafeStr_10579 = "_-JT"
 * @identifier _SafeStr_10665 = "_-S6"
 * @identifier _SafeStr_10797 = "_-Y2g"
 * @identifier _SafeStr_11085 = "_-A1v"
 * @identifier _SafeStr_11174 = "_-I2k"
 * @identifier _SafeStr_11720 = "_-q1b"
 */
