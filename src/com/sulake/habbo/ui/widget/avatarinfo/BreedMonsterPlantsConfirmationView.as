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
   import com.sulake.habbo.avatar.pets.PetFigureData;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session._SafeCls_1826;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BreedMonsterPlantsConfirmationView implements _SafeCls_47, _SafeCls_1739
   {
      
      private static const STATE_NORMAL:int = 0;
      
      private static const STATE_REQUESTED:int = 1;
      
      private static const ELEM_LIST:String = "element_list";
      
      private static const PREVIEW_LIST:String = "preview_list";
      
      private static const ELEM_PLANT1_ITEMLIST:String = "plant1_itemlist";
      
      private static const ELEM_PLANT2_ITEMLIST:String = "plant2_itemlist";
      
      private static const _SafeStr_11085:String = "description";
      
      private static const ELEM_REQUEST:String = "request";
      
      private static const _SafeStr_10490:String = "header_button_close";
      
      private static const _SafeStr_10579:String = "save_button";
      
      private static const _SafeStr_10872:String = "accept_button";
      
      private static const _SafeStr_10510:String = "cancel_button";
      
      private static const _SafeStr_10470:String = "ok_button";
      
      private static const BUTTON_LIST:String = "button_list";
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _SafeStr_4549:AvatarInfoWidget;
      
      private var _windowManager:_SafeCls_63;
      
      private var _assets:_SafeCls_76;
      
      private var _SafeStr_6216:_SafeCls_481;
      
      private var _SafeStr_7499:int;
      
      private var _SafeStr_6863:int;
      
      private var _SafeStr_4853:_SafeCls_1826;
      
      private var _petData2:_SafeCls_1826;
      
      private var _SafeStr_4597:int = 0;
      
      public function BreedMonsterPlantsConfirmationView(param1:AvatarInfoWidget)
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
      
      public function get requestRoomObjectId() : int
      {
         return _SafeStr_7499;
      }
      
      public function get targetRoomObjectId() : int
      {
         return _SafeStr_6863;
      }
      
      public function open(param1:int, param2:int, param3:Boolean) : void
      {
         _SafeStr_7499 = param1;
         _SafeStr_6863 = param2;
         _SafeStr_4853 = _SafeStr_4549.handler.roomSession.userDataManager.getUserDataByIndex(param1);
         _petData2 = _SafeStr_4549.handler.roomSession.userDataManager.getUserDataByIndex(param2);
         _SafeStr_4597 = param3 ? 1 : 0;
         setWindowContent();
         _window.visible = true;
      }
      
      private function resolvePreviewImage(param1:String, param2:String) : BitmapData
      {
         var _loc7_:BitmapData = null;
         var _loc6_:int = 0;
         var _loc3_:PetFigureData = new PetFigureData(param1);
         var _loc5_:_SafeCls_2163 = _SafeStr_4549.handler.roomEngine.getPetImage(_loc3_.typeId,_loc3_.paletteId,_loc3_.color,new Vector3d(90),64,this,true,0,_loc3_.customParts,"std");
         if(_loc5_ != null)
         {
            _loc6_ = _loc5_.id;
            if(_loc6_ > 0)
            {
               _SafeStr_6216.add(_loc6_,param2);
            }
            _loc7_ = _loc5_.data;
         }
         return _loc7_;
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
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.title","name",_SafeStr_4853.name);
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.plant1.name","name",_SafeStr_4853.name);
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.plant2.name","name",_petData2.name);
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.plant1.description","name",_SafeStr_4853.ownerName);
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.plant2.description","name",_petData2.ownerName);
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.plant1.raritylevel","level",_SafeStr_4853.rarityLevel.toString());
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.plant2.raritylevel","level",_petData2.rarityLevel.toString());
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.request","name",_petData2.ownerName);
         if(!_window)
         {
            _window = _windowManager.buildFromXML(_assets.getAssetByName("breed_pets_confirmation_xml").content as XML) as _SafeCls_2110;
            addClickListener("header_button_close");
         }
         _window.center();
         _window.visible = true;
         addClickListener("save_button");
         addClickListener("accept_button");
         addClickListener("cancel_button");
         enableElement("description",false);
         enableElement("request",false);
         enableElement("save_button",false);
         enableElement("save_button",false);
         enableElement("accept_button",false);
         enableElement("cancel_button",true);
         enableElement("cancel_button",true);
         switch(_SafeStr_4597)
         {
            case 0:
               enableElement("description",true);
               enableElement("save_button",true);
               break;
            case 1:
               enableElement("request",true);
               enableElement("accept_button",true);
         }
         var _loc1_:BitmapData = resolvePreviewImage(_SafeStr_4853.figure,"preview_image");
         updatePreviewImage(_loc1_ ?? new BitmapData(10,10),"preview_image");
         _loc1_ = resolvePreviewImage(_petData2.figure,"preview_image2");
         updatePreviewImage(_loc1_ ?? new BitmapData(10,10),"preview_image2");
         arrangeListItems();
         _window.invalidate();
      }
      
      private function arrangeListItems() : void
      {
         arrangeListItem("button_list");
         arrangeListItem("plant1_itemlist");
         arrangeListItem("plant2_itemlist");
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
      
      private function close() : void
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
      
      private function enableElement(param1:String, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_1728 = _window.findChildByName(param1);
         if(_loc3_ != null)
         {
            _loc3_.visible = param2;
         }
      }
      
      private function onMouseClick(param1:WindowMouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "header_button_close":
            case "cancel_button":
               _SafeStr_4549.cancelBreedPets(_SafeStr_7499,_SafeStr_6863);
               close();
               break;
            case "ok_button":
               close();
               break;
            case "accept_button":
               close();
               _SafeStr_4549.acceptBreedPets(_SafeStr_7499,_SafeStr_6863);
               break;
            case "save_button":
               _SafeStr_4549.breedPets(_SafeStr_7499,_SafeStr_6863);
               if(_SafeStr_4853.ownerId != _petData2.ownerId)
               {
                  _SafeStr_4549.showBreedingPetsWaitingConfirmationAlert(requestRoomObjectId,_SafeStr_6863);
               }
               close();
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
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4853 = "_-O2l"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6216 = "_-K2m"
 * @identifier _SafeStr_6863 = "_-l16"
 * @identifier _SafeStr_7499 = "_-Q2V"
 * @identifier _SafeStr_10470 = "_-Dk"
 * @identifier _SafeStr_10490 = "_-a1l"
 * @identifier _SafeStr_10510 = "_-t1i"
 * @identifier _SafeStr_10579 = "_-JT"
 * @identifier _SafeStr_10872 = "_-vm"
 * @identifier _SafeStr_11085 = "_-A1v"
 */
