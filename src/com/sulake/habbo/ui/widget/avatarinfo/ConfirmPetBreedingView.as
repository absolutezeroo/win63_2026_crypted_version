package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar.pets.PetFigureData;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session._SafeCls_1826;
   import com.sulake.habbo.ui.widget.events.BreedingRarityCategoryData;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class ConfirmPetBreedingView implements _SafeCls_47, _SafeCls_1739
   {
      
      private static const ELEM_LIST:String = "element_list";
      
      private static const PREVIEW_LIST:String = "preview_list";
      
      private static const ELEM_PET1_ITEMLIST:String = "pet1_itemlist";
      
      private static const ELEM_PET2_ITEMLIST:String = "pet2_itemlist";
      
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
      
      private var _SafeStr_10785:Boolean = false;
      
      private var _stuffId:int;
      
      private var _rarityCategories:Array;
      
      private var _SafeStr_9492:int;
      
      public function ConfirmPetBreedingView(param1:AvatarInfoWidget)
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
      
      public function open(param1:int, param2:int, param3:int, param4:Array, param5:int, param6:int, param7:int) : void
      {
         _SafeStr_7499 = param1;
         _SafeStr_6863 = param2;
         _SafeStr_4853 = _SafeStr_4549.handler.roomSession.userDataManager.getUserDataByIndex(param1);
         _petData2 = _SafeStr_4549.handler.roomSession.userDataManager.getUserDataByIndex(param2);
         _SafeStr_4853.petLevel = param6;
         _petData2.petLevel = param7;
         _rarityCategories = param4;
         _SafeStr_9492 = param5;
         _stuffId = param3;
         setWindowContent();
         _window.visible = true;
      }
      
      private function resolvePreviewImage(param1:String, param2:String, param3:int = 64) : BitmapData
      {
         var _loc8_:BitmapData = null;
         var _loc7_:int = 0;
         var _loc4_:PetFigureData = new PetFigureData(param1);
         var _loc6_:_SafeCls_2163 = _SafeStr_4549.handler.roomEngine.getPetImage(_loc4_.typeId,_loc4_.paletteId,_loc4_.color,new Vector3d(90),param3,this,true,0,_loc4_.customParts,"std");
         if(_loc6_ != null)
         {
            _loc7_ = _loc6_.id;
            if(_loc7_ > 0)
            {
               _SafeStr_6216.add(_loc7_,param2);
            }
            _loc8_ = _loc6_.data;
         }
         return _loc8_;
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
         var _loc8_:IItemListWindow = null;
         var _loc1_:PetFigureData = null;
         var _loc5_:_SafeCls_2133 = null;
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.title","name",_SafeStr_4853.name);
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.pet1.name","name",_SafeStr_4853.name);
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.pet2.name","name",_petData2.name);
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.pet1.description","name",_SafeStr_4853.ownerName);
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.pet2.description","name",_petData2.ownerName);
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.pet1.level","level",_SafeStr_4853.petLevel.toString());
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.pet2.level","level",_petData2.petLevel.toString());
         _SafeStr_4549.localizations.registerParameter("breedpets.widget.request","name",_petData2.ownerName);
         if(!_window)
         {
            _window = _windowManager.buildFromXML(_assets.getAssetByName("confirm_pet_breeding_xml").content as XML) as _SafeCls_2110;
            addClickListener("header_button_close");
         }
         _window.center();
         _window.visible = true;
         addClickListener("save_button");
         addClickListener("cancel_button");
         enable();
         var _loc6_:BitmapData = resolvePreviewImage(_SafeStr_4853.figure,"preview_image");
         updatePreviewImage(_loc6_ ?? new BitmapData(10,10),"preview_image");
         _loc6_ = resolvePreviewImage(_petData2.figure,"preview_image2");
         updatePreviewImage(_loc6_ ?? new BitmapData(10,10),"preview_image2");
         var _loc4_:_SafeCls_2133 = _windowManager.buildFromXML(_assets.getAssetByName("pet_breeding_pet_preview_xml").content as XML) as _SafeCls_2133;
         var _loc2_:int = 1;
         for each(var _loc3_ in _rarityCategories)
         {
            _SafeStr_4549.localizations.registerParameter("breedpets.confirmation.widget.raritycategory." + _loc2_,"percent",_loc3_.chance.toString());
            _loc8_ = _window.findChildByName("breeds" + _loc2_) as IItemListWindow;
            _loc8_.removeListItems();
            for each(var _loc7_ in _loc3_.breeds)
            {
               _loc1_ = new PetFigureData([_SafeStr_9492,_loc7_].join(" "));
               _loc5_ = _loc4_.clone() as _SafeCls_2133;
               _loc5_.name = "breed." + _loc7_;
               _loc5_.bitmap = new BitmapData(_loc5_.width,_loc5_.height,true,16777215);
               if(_loc8_)
               {
                  _loc8_.addListItem(_loc5_);
               }
               _loc6_ = resolvePreviewImage(_loc1_.figureString,_loc5_.name,64);
               updatePreviewImage(_loc6_ ?? new BitmapData(25,25,true,16777215),_loc5_.name);
            }
            _loc2_++;
         }
         arrangeListItems();
         (_window.findChildByName("puppy.name.input") as ITextFieldWindow).setSelection(0,0);
         _window.invalidate();
      }
      
      private function arrangeListItems() : void
      {
         arrangeListItem("button_list");
         arrangeListItem("pet1_itemlist");
         arrangeListItem("pet2_itemlist");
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
         if(!_window || !param1)
         {
            return;
         }
         var _loc4_:_SafeCls_2133 = _window.findChildByName(param2) as _SafeCls_2133;
         _loc4_.bitmap = new BitmapData(_loc4_.width,_loc4_.height,true,16777215);
         var _loc3_:Point = new Point((_loc4_.width - param1.width) / 2,(_loc4_.height - param1.height) / 2);
         _loc4_.bitmap.copyPixels(param1,param1.rect,_loc3_,null,null,true);
      }
      
      public function close() : void
      {
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      private function disable() : void
      {
         enableElement("description",false,false);
         enableElement("request",false,false);
         enableElement("cancel_button",false,true);
         enableElement("description",false,true);
         enableElement("save_button",false,true);
      }
      
      public function enable() : void
      {
         enableElement("description",false,false);
         enableElement("request",false,false);
         enableElement("cancel_button",true,true);
         enableElement("description",true,true);
         enableElement("save_button",true,true);
      }
      
      private function addClickListener(param1:String) : void
      {
         var _loc2_:_SafeCls_1728 = _window.findChildByName(param1);
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onMouseClick);
         }
      }
      
      private function enableElement(param1:String, param2:Boolean, param3:Boolean) : void
      {
         var _loc4_:_SafeCls_1728 = _window.findChildByName(param1);
         if(_loc4_ != null)
         {
            _loc4_.visible = param3;
            if(param2)
            {
               _loc4_.enable();
            }
            else
            {
               _loc4_.disable();
            }
         }
      }
      
      private function onMouseClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:String = null;
         switch(param1.target.name)
         {
            case "header_button_close":
            case "cancel_button":
               _SafeStr_4549.cancelPetBreeding(_stuffId);
               close();
               break;
            case "ok_button":
               disable();
               break;
            case "save_button":
               _loc2_ = _window.findChildByName("puppy.name.input").caption;
               if(_loc2_.length == 0)
               {
                  _windowManager.simpleAlert("${breedpets.confirmation.alert.title}","${breedpets.confirmation.alert.name.required.head}","${breedpets.confirmation.alert.name.required.desc}");
                  break;
               }
               _SafeStr_4549.confirmPetBreeding(_stuffId,_loc2_,_SafeStr_4853.webID,_petData2.webID);
               disable();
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
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4853 = "_-O2l"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6216 = "_-K2m"
 * @identifier _SafeStr_6863 = "_-l16"
 * @identifier _SafeStr_7499 = "_-Q2V"
 * @identifier _SafeStr_9492 = "_-N1E"
 * @identifier _SafeStr_10470 = "_-Dk"
 * @identifier _SafeStr_10490 = "_-a1l"
 * @identifier _SafeStr_10510 = "_-t1i"
 * @identifier _SafeStr_10579 = "_-JT"
 * @identifier _SafeStr_10785 = "_-n1y"
 * @identifier _SafeStr_10872 = "_-vm"
 * @identifier _SafeStr_11085 = "_-A1v"
 */
