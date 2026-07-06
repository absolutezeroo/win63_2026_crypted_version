package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar.pets.PetCustomPart;
   import com.sulake.habbo.avatar.pets.PetFigureData;
   import com.sulake.habbo.room.PetColorResult;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session._SafeCls_1826;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetUseProductMessage;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class UseProductConfirmationView implements _SafeCls_47, _SafeCls_1739
   {
      
      private static const PRODUCT_PAGE_UKNOWN:int = -1;
      
      private static const PRODUCT_PAGE_SHAMPOO:int = 0;
      
      private static const PRODUCT_PAGE_CUSTOM_PART:int = 1;
      
      private static const PRODUCT_PAGE_CUSTOM_PART_SHAMPOO:int = 2;
      
      private static const PRODUCT_PAGE_SADDLE:int = 3;
      
      private static const PRODUCT_PAGE_REVIVE:int = 4;
      
      private static const PRODUCT_PAGE_REBREED:int = 5;
      
      private static const PRODUCT_PAGE_FERTILIZE:int = 6;
      
      private static const _SafeStr_10490:String = "header_button_close";
      
      private static const _SafeStr_10579:String = "save_button";
      
      private static const _SafeStr_10615:String = "cancel_text";
      
      private static const _SafeStr_10470:String = "ok_button";
      
      private static const _SafeStr_10797:String = "preview_image_region";
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _SafeStr_4549:AvatarInfoWidget;
      
      private var _windowManager:_SafeCls_63;
      
      private var _assets:_SafeCls_76;
      
      private var _SafeStr_7216:int = -1;
      
      private var _SafeStr_6863:int = -1;
      
      private var _SafeStr_7581:int;
      
      private var _SafeStr_5194:_SafeCls_2302;
      
      private var _SafeStr_4853:_SafeCls_1826;
      
      public function UseProductConfirmationView(param1:AvatarInfoWidget)
      {
         super();
         _SafeStr_4549 = param1;
         _windowManager = param1.windowManager;
         _assets = _SafeStr_4549.assets;
      }
      
      public function get requestObjectId() : int
      {
         return _SafeStr_7216;
      }
      
      public function get targetRoomObjectId() : int
      {
         return _SafeStr_6863;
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
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_5769 = true;
         _SafeStr_5194 = null;
         _SafeStr_4853 = null;
      }
      
      public function open(param1:int, param2:int, param3:int) : void
      {
         var _loc5_:int = _SafeStr_4549.handler.roomSession.roomId;
         var _loc6_:IRoomObject = _SafeStr_4549.handler.roomEngine.getRoomObject(_loc5_,param1,10);
         if(_loc6_ != null)
         {
            _SafeStr_5194 = _SafeStr_4549.handler.getFurniData(_loc6_);
            _SafeStr_7216 = _loc6_.getId();
         }
         else
         {
            _SafeStr_5194 = _SafeStr_4549.handler.container.sessionDataManager.getFloorItemData(param1);
            _SafeStr_7216 = param3;
         }
         _SafeStr_6863 = param2;
         _SafeStr_4853 = _SafeStr_4549.handler.roomSession.userDataManager.getUserDataByIndex(param2);
         var _loc4_:int = -1;
         switch(_SafeStr_5194.category - 13)
         {
            case 0:
               _loc4_ = 0;
               break;
            case 1:
               _loc4_ = 1;
               break;
            case 2:
               _loc4_ = 2;
               break;
            case 3:
               _loc4_ = 3;
               break;
            case 7:
               _loc4_ = 4;
               break;
            case 8:
               _loc4_ = 5;
               break;
            case 9:
               _loc4_ = 6;
               break;
            default:
               _SafeCls_51.log("[UseProductConfirmationView.open()] Unsupported furniture category: " + _SafeStr_5194.category);
         }
         setWindowContent(_loc4_);
         _window.center();
         _window.visible = true;
      }
      
      private function setWindowContent(param1:int) : void
      {
         var _loc3_:String = null;
         var _loc2_:BitmapData = new BitmapData(10,10);
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.title","name",_SafeStr_4853.name);
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.title.monsterplant","name",_SafeStr_4853.name);
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.title.monsterplant_rebreed","name",_SafeStr_4853.name);
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.title.monsterplant_fertilize","name",_SafeStr_4853.name);
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.title.monsterplant_rebreed","name",_SafeStr_4853.name);
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.monsterplant.plant.name","name",_SafeStr_4853.name);
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.monsterplant.plant.raritylevel","level",_SafeStr_4853.rarityLevel.toString());
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.monsterplant.plant.description","name",_SafeStr_4853.ownerName);
         if(!_window)
         {
            _loc3_ = "use_product_widget_frame_xml";
            switch(param1 - 4)
            {
               case 0:
                  _loc3_ = "use_product_widget_frame_monsterplant_xml";
                  break;
               case 1:
                  _loc3_ = "use_product_widget_frame_monsterplant_rebreed_xml";
                  break;
               case 2:
                  _loc3_ = "use_product_widget_frame_monsterplant_fertilize_xml";
                  break;
               default:
                  _loc3_ = "use_product_widget_frame_xml";
            }
            _window = _windowManager.buildFromXML(_assets.getAssetByName(_loc3_).content as XML) as _SafeCls_1828;
            addClickListener("header_button_close");
         }
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.text.saddle","productName",_SafeStr_5194.localizedName);
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.text.custompart","productName",_SafeStr_5194.localizedName);
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.text.custompartshampoo","productName",_SafeStr_5194.localizedName);
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.text.shampoo","productName",_SafeStr_5194.localizedName);
         _SafeStr_4549.localizations.registerParameter("useproduct.widget.text.revive_monsterplant","productName",_SafeStr_5194.localizedName);
         (_window as _SafeCls_2110).content.removeChildAt(0);
         var _loc4_:_SafeCls_1728 = createWindow(param1);
         (_window as _SafeCls_2110).content.addChild(_loc4_);
         (_window as _SafeCls_2110).resizeToFitContent();
         switch(param1)
         {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
               addClickListener("preview_image_region");
               addClickListener("save_button");
               addClickListener("cancel_text");
               _loc2_ = resolvePreviewImage(_SafeStr_5194);
               updatePreviewImage(_loc2_);
               _window.invalidate();
               return;
            default:
               throw new Error("Invalid type for use product confirmation content apply: " + param1);
         }
      }
      
      private function createWindow(param1:int) : _SafeCls_1728
      {
         var _loc2_:_SafeCls_1742 = null;
         var _loc3_:* = null;
         switch(param1)
         {
            case 0:
               _loc2_ = _assets.getAssetByName("use_product_controller_shampoo_xml");
               break;
            case 1:
               _loc2_ = _assets.getAssetByName("use_product_controller_custom_part_xml");
               break;
            case 2:
               _loc2_ = _assets.getAssetByName("use_product_controller_custom_part_shampoo_xml");
               break;
            case 3:
               _loc2_ = _assets.getAssetByName("use_product_controller_saddle_xml");
               break;
            case 4:
               _loc2_ = _assets.getAssetByName("use_product_controller_revive_monsterplant_xml");
               break;
            case 5:
               _loc2_ = _assets.getAssetByName("use_product_controller_rebreed_monsterplant_xml");
               break;
            case 6:
               _loc2_ = _assets.getAssetByName("use_product_controller_fertilize_monsterplant_xml");
               break;
            default:
               throw new Error("Invalid type for Use Product View content creation: " + param1);
         }
         return _windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_1728;
      }
      
      private function resolvePreviewImage(param1:_SafeCls_2302) : BitmapData
      {
         var _loc7_:_SafeCls_2163 = null;
         var _loc21_:Array = null;
         var _loc16_:Array = null;
         var _loc18_:Array = null;
         var _loc9_:int = 0;
         var _loc23_:BitmapData = null;
         var _loc2_:int = 0;
         var _loc14_:int = 0;
         var _loc5_:int = 0;
         var _loc20_:PetCustomPart = null;
         var _loc19_:String = null;
         var _loc11_:Array = null;
         var _loc10_:PetColorResult = null;
         var _loc8_:String = null;
         var _loc15_:IRoomObject = null;
         var _loc6_:int = 0;
         if(!param1)
         {
            return null;
         }
         var _loc12_:PetFigureData = new PetFigureData(_SafeStr_4853.figure);
         var _loc3_:Array = param1.customParams.split(" ");
         var _loc17_:int = int(_loc3_[0]);
         var _loc22_:Array = [];
         switch(param1.category - 13)
         {
            case 0:
               if(_loc3_.length < 2)
               {
                  _SafeCls_51.log("[UseProductConfirmationView] Invalid custom params: " + _loc3_);
                  break;
               }
               _loc19_ = _loc3_[1];
               _loc11_ = _SafeStr_4549.handler.roomEngine.getPetColorsByTag(_loc17_,_loc19_);
               _loc10_ = _SafeStr_4549.handler.roomEngine.getPetColor(_loc17_,_loc12_.paletteId);
               for each(var _loc4_ in _loc11_)
               {
                  if(_loc4_.breed == _loc10_.breed)
                  {
                     _loc2_ = int(_loc4_.id);
                     break;
                  }
               }
               _loc7_ = _SafeStr_4549.handler.roomEngine.getPetImage(_loc12_.typeId,_loc2_,_loc12_.color,new Vector3d(90),64,this,true,0,_loc12_.customParts);
               break;
            case 1:
               if(_loc3_.length < 4)
               {
                  _SafeCls_51.log("[UseProductConfirmationView] Invalid custom params: " + _loc3_);
                  break;
               }
               _loc21_ = (_loc3_[1] as String).split(",");
               _loc16_ = (_loc3_[2] as String).split(",");
               _loc18_ = (_loc3_[3] as String).split(",");
               _loc9_ = 0;
               while(_loc9_ < _loc21_.length)
               {
                  _loc14_ = int(_loc21_[_loc9_]);
                  _loc20_ = _loc12_.getCustomPart(_loc14_);
                  _loc2_ = int(_loc18_[_loc9_]);
                  if(_loc20_ != null)
                  {
                     _loc2_ = _loc20_.paletteId;
                  }
                  _loc22_.push(new PetCustomPart(_loc14_,_loc16_[_loc9_],_loc2_));
                  _loc9_++;
               }
               _loc7_ = _SafeStr_4549.handler.roomEngine.getPetImage(_loc12_.typeId,_loc12_.paletteId,_loc12_.color,new Vector3d(90),64,this,true,0,_loc22_);
               break;
            case 2:
               if(_loc3_.length < 3)
               {
                  _SafeCls_51.log("[UseProductConfirmationView] Invalid custom params: " + _loc3_);
                  break;
               }
               _loc21_ = (_loc3_[1] as String).split(",");
               _loc18_ = (_loc3_[2] as String).split(",");
               _loc9_ = 0;
               while(_loc9_ < _loc21_.length)
               {
                  _loc14_ = int(_loc21_[_loc9_]);
                  _loc20_ = _loc12_.getCustomPart(_loc14_);
                  _loc5_ = -1;
                  if(_loc20_ != null)
                  {
                     _loc5_ = _loc20_.partId;
                  }
                  _loc22_.push(new PetCustomPart(_loc21_[_loc9_],_loc5_,_loc18_[_loc9_]));
                  _loc9_++;
               }
               _loc7_ = _SafeStr_4549.handler.roomEngine.getPetImage(_loc12_.typeId,_loc12_.paletteId,_loc12_.color,new Vector3d(90),64,this,true,0,_loc22_);
               break;
            case 3:
               if(_loc3_.length < 4)
               {
                  _SafeCls_51.log("[UseProductConfirmationView] Invalid custom params: " + _loc3_);
                  break;
               }
               _loc21_ = (_loc3_[1] as String).split(",");
               _loc16_ = (_loc3_[2] as String).split(",");
               _loc18_ = (_loc3_[3] as String).split(",");
               _loc9_ = 0;
               while(_loc9_ < _loc21_.length)
               {
                  _loc22_.push(new PetCustomPart(_loc21_[_loc9_],_loc16_[_loc9_],_loc18_[_loc9_]));
                  _loc9_++;
               }
               for each(var _loc13_ in _loc12_.customParts)
               {
                  if(_loc21_.indexOf(_loc13_.layerId) == -1)
                  {
                     _loc22_.push(_loc13_);
                  }
               }
               _loc7_ = _SafeStr_4549.handler.roomEngine.getPetImage(_loc12_.typeId,_loc12_.paletteId,_loc12_.color,new Vector3d(90),64,this,true,0,_loc22_);
               break;
            case 7:
            case 8:
            case 9:
               _loc8_ = null;
               if(_SafeStr_4853 != null)
               {
                  _loc8_ = "rip";
                  _loc15_ = getRoomUserObject(_SafeStr_4853.roomObjectId);
                  if(_loc15_ != null)
                  {
                     _loc8_ = _loc15_.getModel().getString("figure_posture");
                     if(_loc8_ == "rip")
                     {
                        _loc6_ = _SafeStr_4853.petLevel;
                        if(_loc6_ < 7)
                        {
                           _loc8_ = "grw" + _loc6_;
                        }
                        else
                        {
                           _loc8_ = "std";
                        }
                     }
                  }
               }
               _loc7_ = _SafeStr_4549.handler.roomEngine.getPetImage(_loc12_.typeId,_loc12_.paletteId,_loc12_.color,new Vector3d(90),64,this,true,0,_loc12_.customParts,_loc8_);
               break;
            default:
               _SafeCls_51.log("[UseProductConfirmationView] Unsupported furniture category: " + param1.category);
         }
         if(_loc7_ != null)
         {
            _SafeStr_7581 = _loc7_.id;
            _loc23_ = _loc7_.data;
         }
         return _loc23_;
      }
      
      private function getRoomUserObject(param1:int) : IRoomObject
      {
         return _SafeStr_4549.handler.roomEngine.getRoomObject(_SafeStr_4549.handler.roomEngine.activeRoomId,param1,100);
      }
      
      private function updatePreviewImage(param1:BitmapData) : void
      {
         var _loc4_:BitmapData = null;
         if(!_window || !param1)
         {
            return;
         }
         var _loc5_:_SafeCls_2133 = _window.findChildByName("preview_image") as _SafeCls_2133;
         if(_loc5_.bitmap == null)
         {
            _loc5_.bitmap = new BitmapData(_loc5_.width,_loc5_.height);
         }
         var _loc2_:_SafeCls_1742 = _assets.getAssetByName("use_product_preview_bg_png") as _SafeCls_1742;
         if(_loc2_)
         {
            _loc4_ = _loc2_.content as BitmapData;
            _loc5_.bitmap.copyPixels(_loc4_,_loc4_.rect,new Point(0,0));
         }
         var _loc3_:Point = new Point((_loc5_.width - param1.width) / 2,(_loc5_.height - param1.height) / 2);
         _loc5_.bitmap.copyPixels(param1,param1.rect,_loc3_,null,null,true);
      }
      
      private function close() : void
      {
         _window.visible = false;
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
         var _loc2_:RoomWidgetMessage = null;
         switch(param1.target.name)
         {
            case "preview_image_region":
               if(_SafeStr_4853 != null)
               {
                  selectItemFromRoom(_SafeStr_4853.roomObjectId,100);
               }
               break;
            case "header_button_close":
            case "cancel_text":
            case "ok_button":
               close();
               break;
            case "save_button":
               _loc2_ = new RoomWidgetUseProductMessage("RWUPM_PET_PRODUCT",_SafeStr_7216,_SafeStr_4853.webID);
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
      
      private function selectItemFromRoom(param1:int, param2:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:IRoomObject = findRoomObject(param1,param2);
         if(_loc3_ != null)
         {
            _loc4_ = _SafeStr_4549.handler.container.roomSession.roomId;
            _SafeStr_4549.handler.container.roomEngine.selectRoomObject(_loc4_,_loc3_.getId(),param2);
            return true;
         }
         return false;
      }
      
      private function findRoomObject(param1:int, param2:int) : IRoomObject
      {
         var _loc4_:int = _SafeStr_4549.handler.container.roomSession.roomId;
         return _SafeStr_4549.handler.container.roomEngine.getRoomObject(_loc4_,param1,param2);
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
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4853 = "_-O2l"
 * @identifier _SafeStr_5194 = "_-pp"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6863 = "_-l16"
 * @identifier _SafeStr_7216 = "_-H21"
 * @identifier _SafeStr_7581 = "_-zg"
 * @identifier _SafeStr_10470 = "_-Dk"
 * @identifier _SafeStr_10490 = "_-a1l"
 * @identifier _SafeStr_10579 = "_-JT"
 * @identifier _SafeStr_10615 = "_-H25"
 * @identifier _SafeStr_10797 = "_-Y2g"
 */
