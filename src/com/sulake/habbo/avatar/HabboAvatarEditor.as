package com.sulake.habbo.avatar
{
   import _SafePkg_1858.SaveUserNftWardrobeMessageComposer;
   import _SafePkg_1858._SafeCls_3985;
   import _SafePkg_3022._SafeCls_3021;
   import _SafePkg_3435._SafeCls_3434;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.habbo.avatar.common.AvatarEditorGridColorItem;
   import com.sulake.habbo.avatar.common.AvatarEditorGridPartItem;
   import com.sulake.habbo.avatar.common.CategoryData;
   import com.sulake.habbo.avatar.common.ISideContentModel;
   import com.sulake.habbo.avatar.common._SafeCls_2660;
   import com.sulake.habbo.avatar.effects.EffectsModel;
   import com.sulake.habbo.avatar.events.AvatarUpdateEvent;
   import com.sulake.habbo.avatar.figuredata.FigureData;
   import com.sulake.habbo.avatar.generic.BodyModel;
   import com.sulake.habbo.avatar.head.HeadModel;
   import com.sulake.habbo.avatar.hotlooks.HotLooksModel;
   import com.sulake.habbo.avatar.legs.LegsModel;
   import com.sulake.habbo.avatar.misc.MiscModel;
   import com.sulake.habbo.avatar.nft.NftAvatarsModel;
   import com.sulake.habbo.avatar.structure._SafeCls_2201;
   import com.sulake.habbo.avatar.structure.figure.IPartColor;
   import com.sulake.habbo.avatar.structure.figure.ISetType;
   import com.sulake.habbo.avatar.structure.figure._SafeCls_2283;
   import com.sulake.habbo.avatar.structure.figure._SafeCls_1839;
   import com.sulake.habbo.avatar.torso.TorsoModel;
   import com.sulake.habbo.avatar.wardrobe.NftOutfit;
   import com.sulake.habbo.avatar.wardrobe.WardrobeModel;
   import flash.display.BitmapData;
   import flash.utils.Dictionary;
   
   public class HabboAvatarEditor
   {
      
      public static const DEFAULT_MALE_FIGURE:String = "hr-100.hd-180-7.ch-215-66.lg-270-79.sh-305-62.ha-1002-70.wa-2007";
      
      public static const DEFAULT_FEMALE_FIGURE:String = "hr-515-33.hd-600-1.ch-635-70.lg-716-66-62.sh-735-68";
      
      private static const MAX_COLOR_LAYERS:int = 2;
      
      private var _SafeStr_8786:uint;
      
      private var _SafeStr_4571:HabboAvatarEditorManager;
      
      private var _SafeStr_6361:_SafeCls_2201;
      
      private var _SafeStr_4550:AvatarEditorView;
      
      private var _SafeStr_4755:Boolean = false;
      
      private var _categories:_SafeCls_481;
      
      private var _SafeStr_5830:_SafeCls_481;
      
      private var _figures:Dictionary;
      
      private var _SafeStr_4645:String = "M";
      
      private var _figureString:String;
      
      private var _SafeStr_6308:_SafeCls_2054 = null;
      
      private var _SafeStr_8050:Boolean = false;
      
      private var _SafeStr_7954:Boolean = false;
      
      private var _setNftOutfit:NftOutfit = null;
      
      private var _SafeStr_6218:int;
      
      private var _SafeStr_9131:Boolean = false;
      
      private var _SafeStr_6598:_SafeCls_3434;
      
      private var _SafeStr_6634:String;
      
      private var _SafeStr_8697:String = "hr-100.hd-180-7.ch-215-66.lg-270-79.sh-305-62.ha-1002-70.wa-2007";
      
      private var _SafeStr_9530:String = "M";
      
      private var _SafeStr_8867:String = "hr-100.hd-180-7.ch-215-66.lg-270-79.sh-305-62.ha-1002-70.wa-2007";
      
      private var _SafeStr_10034:String = "M";
      
      public function HabboAvatarEditor(param1:uint, param2:HabboAvatarEditorManager, param3:Boolean = false)
      {
         super();
         _SafeStr_8786 = param1;
         _SafeStr_4571 = param2;
         _SafeStr_6361 = _SafeStr_4571.avatarRenderManager.getFigureData();
         _SafeStr_9131 = param3;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6598 != null)
         {
            _SafeStr_4571.communication.removeHabboConnectionMessageEvent(_SafeStr_6598);
            _SafeStr_6598 = null;
         }
         if(_categories != null)
         {
            for each(var _loc2_ in _categories)
            {
               _loc2_.dispose();
               _loc2_ = null;
            }
            _categories = null;
         }
         if(_SafeStr_5830 != null)
         {
            for each(var _loc1_ in _SafeStr_5830)
            {
               _loc1_.dispose();
               _loc1_ = null;
            }
            _SafeStr_5830 = null;
         }
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         _SafeStr_6361 = null;
         _figures = null;
         _SafeStr_6308 = null;
      }
      
      private function init(param1:Array = null) : void
      {
         if(_SafeStr_4755)
         {
            return;
         }
         if(_SafeStr_4571.communication)
         {
            _SafeStr_6598 = new _SafeCls_3434(onUserNftWardrobeMessage);
            _SafeStr_4571.communication.addHabboConnectionMessageEvent(_SafeStr_6598);
            sendGetSelectedNftWardrobeOutfitMessage();
         }
         _categories = new _SafeCls_481();
         _SafeStr_5830 = new _SafeCls_481();
         _SafeStr_5830.add("wardrobe",new WardrobeModel(this));
         _SafeStr_4550 = new AvatarEditorView(this,param1);
         _figures = new Dictionary();
         _figures["M"] = new FigureData(this);
         _figures["F"] = new FigureData(this);
         var _loc3_:FigureData = _figures["M"];
         var _loc2_:FigureData = _figures["F"];
         _loc3_.loadAvatarData("hr-100.hd-180-7.ch-215-66.lg-270-79.sh-305-62.ha-1002-70.wa-2007","M");
         _loc2_.loadAvatarData("hr-515-33.hd-600-1.ch-635-70.lg-716-66-62.sh-735-68","F");
         _categories.add("generic",new BodyModel(this));
         _categories.add("head",new HeadModel(this));
         _categories.add("torso",new TorsoModel(this));
         _categories.add("legs",new LegsModel(this));
         _categories.add("misc",new MiscModel(this));
         if(param1 == null || param1.indexOf("hotlooks") > -1)
         {
            _categories.add("hotlooks",new HotLooksModel(this));
         }
         _categories.add("effects",new EffectsModel(this));
         _categories.add("nfts",new NftAvatarsModel(this));
         _SafeStr_4755 = true;
      }
      
      private function sendGetSelectedNftWardrobeOutfitMessage() : void
      {
         if(_SafeStr_4571.communication)
         {
            _SafeStr_4571.communication.connection.send(new _SafeCls_3985());
         }
      }
      
      private function onUserNftWardrobeMessage(param1:_SafeCls_3434) : void
      {
         _SafeStr_6634 = param1.getParser().currentTokenId;
         _SafeStr_8697 = param1.getParser().fallbackFigureString;
         _SafeStr_9530 = param1.getParser().fallbackFigureGender;
         if(hasNftOutfit() && _SafeStr_4550.currentViewId != "nfts")
         {
            loadFallbackFigure();
         }
      }
      
      public function loadAvatarInEditor(param1:String, param2:String, param3:int = 0) : void
      {
         switch(param2)
         {
            case "M":
            case "m":
            case "M":
               param2 = "M";
               break;
            case "F":
            case "f":
            case "F":
               param2 = "F";
               break;
            default:
               param2 = "M";
         }
         this.clubMemberLevel = param3;
         var _loc4_:Boolean = false;
         var _loc5_:FigureData = _figures[param2];
         if(_loc5_ == null)
         {
            return;
         }
         _loc5_.loadAvatarData(param1,param2);
         if(param2 != this.gender)
         {
            this.gender = param2;
            _loc4_ = true;
         }
         if(_figureString != param1)
         {
            _figureString = param1;
            _loc4_ = true;
         }
         if(_categories && _loc4_)
         {
            for each(var _loc6_ in _categories)
            {
               _loc6_.reset();
            }
         }
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.update();
         }
      }
      
      public function getFigureSetType(param1:String) : ISetType
      {
         if(_SafeStr_6361 == null)
         {
            return null;
         }
         return _SafeStr_6361.getSetType(param1);
      }
      
      public function getPalette(param1:int) : _SafeCls_2283
      {
         if(_SafeStr_6361 == null)
         {
            return null;
         }
         return _SafeStr_6361.getPalette(param1);
      }
      
      public function openWindow(param1:_SafeCls_2054, param2:Array = null, param3:Boolean = false, param4:String = null, param5:String = "generic") : _SafeCls_2110
      {
         _SafeStr_6308 = param1;
         _SafeStr_8050 = param3;
         init(param2);
         selectDefaultCategory(param2,param5);
         return _SafeStr_4550.getFrame(param2,param4);
      }
      
      public function embedToContext(param1:_SafeCls_1828 = null, param2:_SafeCls_2054 = null, param3:Array = null, param4:Boolean = false) : Boolean
      {
         _SafeStr_6308 = param2;
         _SafeStr_8050 = param4;
         init(param3);
         _SafeStr_4550.embedToContext(param1,param3);
         selectDefaultCategory(param3);
         return true;
      }
      
      private function selectDefaultCategory(param1:Array, param2:String = "generic") : void
      {
         var _loc3_:Boolean = param1 != null && param1.length > 0;
         if(param2 != null && (!_loc3_ || param1.indexOf(param2) >= 0))
         {
            toggleAvatarEditorPage(param2);
         }
         else if(_loc3_)
         {
            toggleAvatarEditorPage(param1[0]);
         }
         else
         {
            toggleAvatarEditorPage("generic");
         }
      }
      
      public function get instanceId() : uint
      {
         return _SafeStr_8786;
      }
      
      public function hide() : void
      {
         _SafeStr_4550.hide();
      }
      
      public function getCategoryWindowContainer(param1:String) : _SafeCls_1728
      {
         var _loc2_:_SafeCls_2660 = _categories.getValue(param1) as _SafeCls_2660;
         if(_loc2_ != null)
         {
            return _loc2_.getWindowContainer();
         }
         return null;
      }
      
      public function activateCategory(param1:String) : void
      {
         var _loc2_:_SafeCls_2660 = _categories.getValue(param1) as _SafeCls_2660;
         if(_loc2_)
         {
            _loc2_.switchCategory();
         }
      }
      
      public function getSideContentWindowContainer(param1:String) : _SafeCls_1828
      {
         var _loc2_:ISideContentModel = _SafeStr_5830.getValue(param1) as ISideContentModel;
         if(_loc2_ != null)
         {
            return _loc2_.getWindowContainer();
         }
         return null;
      }
      
      public function toggleAvatarEditorPage(param1:String) : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.toggleCategoryView(param1,false);
         }
      }
      
      public function useClubClothing() : void
      {
         if(_categories == null)
         {
            return;
         }
         update();
      }
      
      public function disableClubClothing() : void
      {
         if(_categories == null)
         {
            return;
         }
         update();
      }
      
      public function get figureData() : FigureData
      {
         return _figures[_SafeStr_4645];
      }
      
      public function saveCurrentSelection() : void
      {
         var _loc1_:String = figureData.getFigureString();
         var _loc2_:String = figureData.gender;
         if(_SafeStr_6308 != null)
         {
            _SafeStr_6308.saveFigure(_loc1_,_loc2_);
         }
         else
         {
            if(_SafeStr_4571.communication)
            {
               if(_setNftOutfit != null)
               {
                  _SafeStr_4571.communication.connection.send(new SaveUserNftWardrobeMessageComposer(_setNftOutfit.id));
                  sendGetSelectedNftWardrobeOutfitMessage();
                  _setNftOutfit = null;
               }
               else
               {
                  _SafeStr_4571.communication.connection.send(new _SafeCls_3021(_loc1_,_loc2_));
               }
            }
            if(hasNftOutfit())
            {
               _SafeStr_6634 = null;
            }
            _SafeStr_4571.events.dispatchEvent(new AvatarUpdateEvent(_loc1_));
            if(_SafeStr_7954)
            {
               if(figureData.avatarEffectType != -1)
               {
                  _SafeStr_4571.inventory.setEffectSelected(figureData.avatarEffectType);
               }
               else
               {
                  _SafeStr_4571.inventory.deselectAllEffects(true);
               }
            }
            _SafeStr_7954 = false;
         }
      }
      
      public function generateDataContent(param1:_SafeCls_2660, param2:String) : CategoryData
      {
         var _loc21_:int = 0;
         var _loc14_:_SafeCls_1839 = null;
         var _loc9_:AvatarEditorGridPartItem = null;
         var _loc22_:ISetType = null;
         var _loc10_:_SafeCls_2283 = null;
         var _loc13_:Array = null;
         var _loc12_:Array = null;
         var _loc19_:Boolean = false;
         var _loc11_:int = 0;
         var _loc15_:Boolean = false;
         var _loc18_:AvatarEditorGridColorItem = null;
         var _loc26_:int = 0;
         var _loc30_:Array = null;
         var _loc17_:int = 0;
         var _loc32_:Boolean = false;
         var _loc33_:BitmapDataAsset = null;
         var _loc25_:BitmapData = null;
         var _loc24_:_SafeCls_1828 = null;
         var _loc29_:Boolean = false;
         var _loc31_:_SafeCls_481 = null;
         var _loc16_:int = 0;
         var _loc27_:int = 0;
         var _loc6_:Boolean = false;
         var _loc34_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc20_:BitmapDataAsset = null;
         var _loc23_:BitmapData = null;
         var _loc7_:_SafeCls_1828 = null;
         var _loc5_:Array = null;
         if(!param1)
         {
            return null;
         }
         if(!param2)
         {
            return null;
         }
         var _loc4_:Array = [];
         var _loc8_:Array = [];
         _loc21_ = 0;
         while(_loc21_ < 2)
         {
            _loc8_.push([]);
            _loc21_++;
         }
         _loc22_ = getFigureSetType(param2);
         if(!_loc22_)
         {
            return null;
         }
         if(_loc22_ != null)
         {
            _loc10_ = getPalette(_loc22_.paletteID);
            if(!_loc10_)
            {
               return null;
            }
            _loc13_ = figureData.getColourIds(param2);
            if(!_loc13_)
            {
               _loc13_ = [];
            }
            _loc12_ = new Array(_loc13_.length);
            _loc19_ = showClubItemsDimmedConfiguration();
            for each(var _loc28_ in _loc10_.colors)
            {
               if(_loc28_.isSelectable && (_loc19_ || clubMemberLevel >= _loc28_.clubLevel))
               {
                  _loc11_ = 0;
                  while(_loc11_ < 2)
                  {
                     _loc15_ = clubMemberLevel < _loc28_.clubLevel;
                     _loc18_ = new AvatarEditorGridColorItem(AvatarEditorView.COLOUR_WINDOW.clone() as _SafeCls_1828,param1,_loc28_,_loc15_);
                     _loc8_[_loc11_].push(_loc18_);
                     _loc11_++;
                  }
                  if(param2 != "hd")
                  {
                     _loc26_ = 0;
                     while(_loc26_ < _loc13_.length)
                     {
                        if(_loc28_.id == _loc13_[_loc26_])
                        {
                           _loc12_[_loc26_] = _loc28_;
                        }
                        _loc26_++;
                     }
                  }
               }
            }
            if(_loc19_)
            {
               _loc17_ = 2;
               _loc30_ = _SafeStr_4571.avatarRenderManager.getMandatoryAvatarPartSetIds(gender,_loc17_);
            }
            else
            {
               _loc30_ = _SafeStr_4571.avatarRenderManager.getMandatoryAvatarPartSetIds(gender,clubMemberLevel);
            }
            _loc32_ = _loc30_.indexOf(param2) == -1;
            if(_loc32_)
            {
               _loc33_ = _SafeStr_4571.windowManager.assets.getAssetByName("avatar_editor_generic_remove_selection") as BitmapDataAsset;
               _loc25_ = (_loc33_.content as BitmapData).clone();
               _loc24_ = AvatarEditorView.THUMB_WINDOW.clone() as _SafeCls_1828;
               _loc24_.name = "REMOVE_ITEM";
               _loc9_ = new AvatarEditorGridPartItem(_loc24_,param1,null,null,false);
               _loc9_.iconImage = _loc25_;
               _loc4_.push(_loc9_);
            }
            _loc29_ = param2 != "hd";
            _loc31_ = _loc22_.partSets;
            _loc16_ = int(_loc31_.length);
            _loc27_ = _loc16_ - 1;
            while(_loc27_ >= 0)
            {
               _loc14_ = _loc31_.getWithIndex(_loc27_);
               _loc6_ = false;
               if(_loc14_.gender == "U")
               {
                  _loc6_ = true;
               }
               else if(_loc14_.gender == gender)
               {
                  _loc6_ = true;
               }
               if(_loc14_.isSelectable && _loc6_ && (_loc19_ || clubMemberLevel >= _loc14_.clubLevel))
               {
                  _loc34_ = clubMemberLevel < _loc14_.clubLevel;
                  _loc3_ = true;
                  if(_loc14_.isSellable)
                  {
                     _loc3_ = manager.inventory && _SafeStr_4571.inventory.hasFigureSetIdInInventory(_loc14_.id) || isDevelopmentEditor();
                  }
                  if(_loc3_)
                  {
                     _loc9_ = new AvatarEditorGridPartItem(AvatarEditorView.THUMB_WINDOW.clone() as _SafeCls_1828,param1,_loc14_,_loc12_,_loc29_,_loc34_);
                     _loc4_.push(_loc9_);
                  }
               }
               _loc27_--;
            }
         }
         _loc4_.sort(showClubItemsFirst ? orderByClubDesc : orderByClubAsc);
         if(_SafeStr_9131 || _SafeStr_4571.getBoolean("avatareditor.support.sellablefurni"))
         {
            _loc20_ = _SafeStr_4571.windowManager.assets.getAssetByName("camera_zoom_in") as BitmapDataAsset;
            _loc23_ = (_loc20_.content as BitmapData).clone();
            _loc7_ = AvatarEditorView.THUMB_WINDOW.clone() as _SafeCls_1828;
            _loc7_.name = "GET_MORE";
            _loc9_ = new AvatarEditorGridPartItem(_loc7_,param1,null,null,false);
            _loc9_.iconImage = _loc23_;
            _loc4_.push(_loc9_);
         }
         _loc21_ = 0;
         while(_loc21_ < 2)
         {
            _loc5_ = _loc8_[_loc21_] as Array;
            _loc5_.sort(orderPaletteByClub);
            _loc21_++;
         }
         return new CategoryData(_loc4_,_loc8_);
      }
      
      public function isSideContentEnabled() : Boolean
      {
         return _SafeStr_8050;
      }
      
      public function hasInvalidClubItems() : Boolean
      {
         var _loc1_:Boolean = false;
         for each(var _loc2_ in getCategoryValues())
         {
            if(_loc2_ != null)
            {
               _loc1_ = _loc2_.hasClubItemsOverLevel(clubMemberLevel);
               if(_loc1_)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function hasInvalidSellableItems() : Boolean
      {
         var _loc1_:Boolean = false;
         for each(var _loc2_ in getCategoryValues())
         {
            if(_loc2_ != null)
            {
               _loc1_ = _loc2_.hasInvalidSellableItems(_SafeStr_4571.inventory);
               if(_loc1_)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function stripClubItems() : void
      {
         for each(var _loc1_ in getCategoryValues())
         {
            if(_loc1_ != null)
            {
               _loc1_.stripClubItemsOverLevel(clubMemberLevel);
            }
         }
         figureData.updateView();
      }
      
      public function stripInvalidSellableItems() : void
      {
         for each(var _loc1_ in getCategoryValues())
         {
            if(_loc1_ != null)
            {
               _loc1_.stripInvalidSellableItems();
            }
         }
         figureData.updateView();
      }
      
      private function getCategoryValues() : Array
      {
         if(_categories == null)
         {
            return [];
         }
         var _loc1_:Array = _categories.getValues();
         return _loc1_ ?? [];
      }
      
      public function getDefaultColour(param1:String) : int
      {
         var _loc3_:_SafeCls_2283 = null;
         var _loc2_:ISetType = getFigureSetType(param1);
         if(_loc2_ != null)
         {
            _loc3_ = getPalette(_loc2_.paletteID);
            for each(var _loc4_ in _loc3_.colors)
            {
               if(_loc4_.isSelectable && clubMemberLevel >= _loc4_.clubLevel)
               {
                  return _loc4_.id;
               }
            }
         }
         return -1;
      }
      
      private function orderByClubAsc(param1:AvatarEditorGridPartItem, param2:AvatarEditorGridPartItem) : Number
      {
         var _loc4_:Number = param1.partSet?.clubLevel;
         var _loc5_:Number = param2.partSet?.clubLevel;
         var _loc6_:Boolean = param1.partSet?.isSellable;
         var _loc3_:Boolean = param2.partSet?.isSellable;
         if(_loc6_ && !_loc3_)
         {
            return 1;
         }
         if(_loc3_ && !_loc6_)
         {
            return -1;
         }
         if(_loc4_ < _loc5_)
         {
            return -1;
         }
         if(_loc4_ > _loc5_)
         {
            return 1;
         }
         if(param1.partSet.id < param2.partSet.id)
         {
            return -1;
         }
         if(param1.partSet.id > param2.partSet.id)
         {
            return 1;
         }
         return 0;
      }
      
      private function orderByClubDesc(param1:AvatarEditorGridPartItem, param2:AvatarEditorGridPartItem) : Number
      {
         var _loc4_:Number = param1.partSet?.clubLevel;
         var _loc5_:Number = param2.partSet?.clubLevel;
         var _loc6_:Boolean = param1.partSet?.isSellable;
         var _loc3_:Boolean = param2.partSet?.isSellable;
         if(_loc6_ && !_loc3_)
         {
            return 1;
         }
         if(_loc3_ && !_loc6_)
         {
            return -1;
         }
         if(_loc4_ > _loc5_)
         {
            return -1;
         }
         if(_loc4_ < _loc5_)
         {
            return 1;
         }
         if(param1.partSet.id > param2.partSet.id)
         {
            return -1;
         }
         if(param1.partSet.id < param2.partSet.id)
         {
            return 1;
         }
         return 0;
      }
      
      private function orderPaletteByClub(param1:AvatarEditorGridColorItem, param2:AvatarEditorGridColorItem) : Number
      {
         var _loc3_:Number = param1.partColor == null ? -1 : param1.partColor.clubLevel as Number;
         var _loc4_:Number = param2.partColor == null ? -1 : param2.partColor.clubLevel as Number;
         if(_loc3_ < _loc4_)
         {
            return -1;
         }
         if(_loc3_ > _loc4_)
         {
            return 1;
         }
         if(param1.partColor.index < param2.partColor.index)
         {
            return -1;
         }
         if(param1.partColor.index > param2.partColor.index)
         {
            return 1;
         }
         return 0;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function set gender(param1:String) : void
      {
         if(_SafeStr_4645 == param1)
         {
            return;
         }
         _SafeStr_4645 = param1;
         for each(var _loc2_ in _categories)
         {
            _loc2_.reset();
         }
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.update();
         }
      }
      
      public function get handler() : AvatarEditorMessageHandler
      {
         return _SafeStr_4571.handler;
      }
      
      public function get wardrobe() : WardrobeModel
      {
         if(!_SafeStr_4755)
         {
            return null;
         }
         return _SafeStr_5830.getValue("wardrobe");
      }
      
      public function get effects() : EffectsModel
      {
         if(!_SafeStr_4755)
         {
            return null;
         }
         return _categories.getValue("effects");
      }
      
      public function set clubMemberLevel(param1:int) : void
      {
         _SafeStr_6218 = param1;
      }
      
      public function get clubMemberLevel() : int
      {
         if(!_SafeStr_6218)
         {
            return _SafeStr_4571.sessionData.clubLevel;
         }
         return _SafeStr_6218;
      }
      
      public function verifyClubLevel() : Boolean
      {
         return _SafeStr_4571.catalog.verifyClubLevel();
      }
      
      private function get showClubItemsFirst() : Boolean
      {
         return _SafeStr_4571.getBoolean("avatareditor.show.clubitems.first");
      }
      
      private function showClubItemsDimmedConfiguration() : Boolean
      {
         return _SafeStr_4571.getBoolean("avatareditor.show.clubitems.dimmed");
      }
      
      public function get manager() : HabboAvatarEditorManager
      {
         return _SafeStr_4571;
      }
      
      public function update() : void
      {
         var _loc1_:* = null;
         var _loc2_:* = null;
         for each(_loc1_ in _categories)
         {
            _loc1_.reset();
         }
         for each(_loc2_ in _SafeStr_5830)
         {
            _loc2_.reset();
         }
         if(_SafeStr_4550)
         {
            _SafeStr_4550.update();
         }
      }
      
      public function setAvatarEffectType(param1:int) : void
      {
         figureData.avatarEffectType = param1;
         figureData.updateView();
         _SafeStr_7954 = true;
      }
      
      public function setNftOutfit(param1:NftOutfit) : void
      {
         _setNftOutfit = param1;
         _SafeStr_8867 = figureData.getFigureString();
         _SafeStr_10034 = figureData.gender;
      }
      
      public function hasSetNftOutfitInViewer() : Boolean
      {
         return _setNftOutfit != null;
      }
      
      public function loadNftFigure() : void
      {
         var _loc1_:NftAvatarsModel = null;
         var _loc2_:NftOutfit = null;
         if(_setNftOutfit)
         {
            loadAvatarInEditor(_setNftOutfit.figure,_setNftOutfit.gender,_SafeStr_6218);
         }
         else if(_SafeStr_6634 != null)
         {
            _loc1_ = _categories.getValue("nfts");
            if(_loc1_)
            {
               _loc2_ = _loc1_.getNftAvatarByTokenId(_SafeStr_6634);
               if(_loc2_)
               {
                  setNftOutfit(_loc2_);
                  loadAvatarInEditor(_loc2_.figure,_loc2_.gender,_SafeStr_6218);
               }
            }
         }
      }
      
      public function loadRollbackFigure() : void
      {
         if(_setNftOutfit)
         {
            loadAvatarInEditor(_SafeStr_8867,_SafeStr_10034,_SafeStr_6218);
         }
      }
      
      public function loadFallbackFigure() : void
      {
         if(_SafeStr_8697)
         {
            loadAvatarInEditor(_SafeStr_8697,_SafeStr_9530,_SafeStr_6218);
         }
      }
      
      public function hasNftOutfit() : Boolean
      {
         return _SafeStr_6634 != null;
      }
      
      public function get view() : AvatarEditorView
      {
         return _SafeStr_4550;
      }
      
      public function openHabboClubAdWindow() : void
      {
         if(_SafeStr_4571.catalog)
         {
            _SafeStr_4571.catalog.openClubCenter();
         }
      }
      
      public function isDevelopmentEditor() : Boolean
      {
         return _SafeStr_8786 == 3;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1839 = "_-Y2Y"
 * @identifier _SafeCls_2054 = "_-ay"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2201 = "_-y1I"
 * @identifier _SafeCls_2283 = "_-AC"
 * @identifier _SafeCls_2660 = "_-Y1i"
 * @identifier _SafeCls_3021 = "_-Z28"
 * @identifier _SafeCls_3434 = "_-V1m"
 * @identifier _SafeCls_3985 = "_-P1U"
 * @identifier _SafePkg_1858 = "_-12N"
 * @identifier _SafePkg_3022 = "_-O2w"
 * @identifier _SafePkg_3435 = "_-r16"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_4755 = "_-827"
 * @identifier _SafeStr_5830 = "_-u1O"
 * @identifier _SafeStr_6218 = "_-O2o"
 * @identifier _SafeStr_6308 = "_-uq"
 * @identifier _SafeStr_6361 = "_-I1x"
 * @identifier _SafeStr_6598 = "_-S2i"
 * @identifier _SafeStr_6634 = "_-w1h"
 * @identifier _SafeStr_7954 = "_-T11"
 * @identifier _SafeStr_8050 = "_-N14"
 * @identifier _SafeStr_8697 = "_-lo"
 * @identifier _SafeStr_8786 = "_-t1G"
 * @identifier _SafeStr_8867 = "_-E26"
 * @identifier _SafeStr_9131 = "_-t9"
 * @identifier _SafeStr_9530 = "_-T1G"
 * @identifier _SafeStr_10034 = "_-K2U"
 */
