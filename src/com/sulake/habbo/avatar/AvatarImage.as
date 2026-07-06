package com.sulake.habbo.avatar
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.avatar.actions.ActionDefinition;
   import com.sulake.habbo.avatar.actions.ActiveActionData;
   import com.sulake.habbo.avatar.actions._SafeCls_2769;
   import com.sulake.habbo.avatar.actions._SafeCls_3134;
   import com.sulake.habbo.avatar.alias.AssetAliasCollection;
   import com.sulake.habbo.avatar.animation.Animation;
   import com.sulake.habbo.avatar.animation.ISpriteDataContainer;
   import com.sulake.habbo.avatar.animation._SafeCls_3138;
   import com.sulake.habbo.avatar.animation._SafeCls_2715;
   import com.sulake.habbo.avatar.cache.AvatarImageCache;
   import com.sulake.habbo.avatar.structure.AvatarCanvas;
   import com.sulake.habbo.avatar.structure.figure.IPartColor;
   import com.sulake.habbo.utils._SafeCls_2871;
   import flash.display.BitmapData;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   
   public class AvatarImage implements _SafeCls_1793, _SafeCls_47, _SafeCls_1792
   {
      
      private static const CHANNELS_EQUAL:String = "CHANNELS_EQUAL";
      
      private static const CHANNELS_UNIQUE:String = "CHANNELS_UNIQUE";
      
      private static const CHANNELS_RED:String = "CHANNELS_RED";
      
      private static const CHANNELS_GREEN:String = "CHANNELS_GREEN";
      
      private static const CHANNELS_BLUE:String = "CHANNELS_BLUE";
      
      private static const CHANNELS_SATURATED:String = "CHANNELS_SATURATED";
      
      private static const DEFAULT_ACTION:String = "Default";
      
      private static const DEFAULT_DIR:int = 2;
      
      private static const DEFAULT_AVATAR_SET:String = "full";
      
      private static const MAX_IDLE_FRAMES:* = 8;
      
      private static const MAX_OTHER_FRAMES:* = 4;
      
      private static const DEFAULT_POINT:Point = new Point(0,0);
      
      protected var _SafeStr_4605:AvatarStructure;
      
      protected var _SafeStr_4751:String;
      
      protected var _SafeStr_5276:int;
      
      protected var _headDirection:int;
      
      protected var _SafeStr_4710:_SafeCls_2769;
      
      protected var _SafeStr_5769:Boolean;
      
      protected var _SafeStr_5318:Array = [];
      
      protected var _assets:AssetAliasCollection;
      
      protected var _cache:AvatarImageCache;
      
      protected var _SafeStr_5551:AvatarFigureContainer;
      
      protected var _SafeStr_5213:_SafeCls_3138;
      
      protected var _SafeStr_4868:Array = [];
      
      protected var _SafeStr_4582:BitmapData;
      
      private var _defaultAction:_SafeCls_2769;
      
      private var _SafeStr_6342:_SafeCls_2769;
      
      private var _SafeStr_4927:int = 0;
      
      private var _SafeStr_8079:int = 0;
      
      private var _changes:Boolean;
      
      private var _sprites:Vector.<ISpriteDataContainer>;
      
      private var _SafeStr_5118:Boolean;
      
      private var _SafeStr_6666:Boolean = false;
      
      private var _SafeStr_5731:Boolean = false;
      
      private var _SafeStr_4997:Array;
      
      private var _lastActionsStr:String;
      
      private var _currentActionsStr:String;
      
      private var _fullImageCache:_SafeCls_481;
      
      protected var _SafeStr_5749:Boolean = false;
      
      private var _useFullImageCache:Boolean;
      
      private var _SafeStr_6904:int = -1;
      
      private var _SafeStr_10154:int;
      
      private var _SafeStr_6707:Array = [];
      
      private var _SafeStr_8348:int = -1;
      
      private var _SafeStr_8065:String = null;
      
      private var _SafeStr_7851:String = null;
      
      private var _SafeStr_8557:EffectAssetDownloadManager;
      
      private var _SafeStr_8374:_SafeCls_1792;
      
      public function AvatarImage(param1:AvatarStructure, param2:AssetAliasCollection, param3:AvatarFigureContainer, param4:String, param5:EffectAssetDownloadManager, param6:_SafeCls_1792)
      {
         super();
         _changes = true;
         _SafeStr_8557 = param5;
         _SafeStr_4605 = param1;
         _assets = param2;
         _SafeStr_4751 = param4;
         _SafeStr_8374 = param6;
         var _loc7_:Boolean = false;
         if(_SafeStr_4751 == null)
         {
            _SafeStr_4751 = "h";
         }
         else if(_SafeStr_4751 == "h_50")
         {
            _loc7_ = true;
            _SafeStr_4751 = "sh";
         }
         if(param3 == null)
         {
            param3 = new AvatarFigureContainer("hr-893-45.hd-180-2.ch-210-66.lg-270-82.sh-300-91.wa-2007-.ri-1-");
            _SafeCls_51.log("Using default avatar figure");
         }
         _SafeStr_5551 = param3;
         _cache = new AvatarImageCache(_SafeStr_4605,this,_assets,_SafeStr_4751,_loc7_);
         setDirection("full",2);
         _SafeStr_4868 = [];
         _defaultAction = new ActiveActionData("std");
         _defaultAction.definition = _SafeStr_4605.getDefaultActionDefinition();
         _SafeStr_6342 = new ActiveActionData("lay");
         _SafeStr_6342.definition = _SafeStr_4605.getDefaultLayActionDefinition();
         resetActions();
         _fullImageCache = new _SafeCls_481();
      }
      
      public function getServerRenderData() : Array
      {
         getAvatarPartsForCamera("full");
         return _cache.getServerRenderData();
      }
      
      public function dispose() : void
      {
         if(!_SafeStr_5769)
         {
            _SafeStr_4605 = null;
            _assets = null;
            _SafeStr_4710 = null;
            _SafeStr_5551 = null;
            _SafeStr_5213 = null;
            _SafeStr_4868 = null;
            if(_SafeStr_4582)
            {
               _SafeStr_4582.dispose();
            }
            if(_cache)
            {
               _cache.dispose();
               _cache = null;
            }
            if(_fullImageCache)
            {
               for each(var _loc1_ in _fullImageCache)
               {
                  _loc1_.dispose();
               }
               _fullImageCache.dispose();
               _fullImageCache = null;
            }
            _SafeStr_4582 = null;
            _SafeStr_5318 = null;
            _SafeStr_5769 = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function getFigure() : _SafeCls_1987
      {
         return _SafeStr_5551;
      }
      
      public function getScale() : String
      {
         return _SafeStr_4751;
      }
      
      public function getPartColor(param1:String) : IPartColor
      {
         return _SafeStr_4605.getPartColor(_SafeStr_5551,param1);
      }
      
      public function setDirection(param1:String, param2:int) : void
      {
         param2 += _SafeStr_8079;
         if(param2 < 0)
         {
            param2 = 7 + (param2 + 1);
         }
         if(param2 > 7)
         {
            param2 -= 7 + 1;
         }
         if(_SafeStr_4605.isMainAvatarSet(param1))
         {
            _SafeStr_5276 = param2;
         }
         if(param1 == "head" || param1 == "full")
         {
            if(param1 == "head" && isHeadTurnPreventedByAction())
            {
               param2 = _SafeStr_5276;
            }
            _headDirection = param2;
         }
         _cache.setDirection(param1,param2);
         _changes = true;
      }
      
      public function setDirectionAngle(param1:String, param2:int) : void
      {
         var _loc3_:int = 0;
         _loc3_ = param2 / 45;
         setDirection(param1,_loc3_);
      }
      
      public function getSprites() : Vector.<ISpriteDataContainer>
      {
         return _sprites;
      }
      
      public function getCanvasOffsets() : Array
      {
         return _SafeStr_5318;
      }
      
      public function getLayerData(param1:ISpriteDataContainer) : _SafeCls_2715
      {
         return _SafeStr_4605.getBodyPartData(param1.animation.id,_SafeStr_4927,param1.id);
      }
      
      public function updateAnimationByFrames(param1:int = 1) : void
      {
         _SafeStr_4927 += param1;
         _changes = true;
      }
      
      public function resetAnimationFrameCounter() : void
      {
         _SafeStr_4927 = 0;
         _changes = true;
      }
      
      private function getFullImageCacheKey() : String
      {
         var _loc2_:int = 0;
         var _loc1_:* = null;
         var _loc3_:int = 0;
         if(!_useFullImageCache)
         {
            return null;
         }
         if(_SafeStr_4997.length == 1 && _SafeStr_5276 == _headDirection)
         {
            if(_currentActionsStr == "std" || _currentActionsStr == "lay" || _currentActionsStr == "sit")
            {
               _loc2_ = _SafeStr_4927 % 8;
            }
            else
            {
               _loc2_ = _SafeStr_4927 % 4;
            }
            return _SafeStr_5276 + _currentActionsStr + _loc2_;
         }
         if(_SafeStr_4997.length == 2)
         {
            for each(_loc1_ in _SafeStr_4997)
            {
               if(_loc1_.actionType == "fx" && (_loc1_.actionParameter == "33" || _loc1_.actionParameter == "34" || _loc1_.actionParameter == "35" || _loc1_.actionParameter == "36"))
               {
                  return _SafeStr_5276 + _currentActionsStr + 0;
               }
               if(_loc1_.actionType == "fx" && (_loc1_.actionParameter == "38" || _loc1_.actionParameter == "39"))
               {
                  _loc3_ = _SafeStr_4927 % 11;
                  return _SafeStr_5276 + "_" + _headDirection + _currentActionsStr + _loc3_;
               }
            }
         }
         return null;
      }
      
      private function getBodyParts(param1:String, param2:String, param3:int) : Array
      {
         if(param3 != _SafeStr_8348 || param2 != _SafeStr_8065 || param1 != _SafeStr_7851)
         {
            _SafeStr_8348 = param3;
            _SafeStr_8065 = param2;
            _SafeStr_7851 = param1;
            _SafeStr_6707 = _SafeStr_4605.getBodyParts(param1,param2,param3);
         }
         return _SafeStr_6707;
      }
      
      public function getAvatarPartsForCamera(param1:String) : void
      {
         var _loc4_:String = null;
         var _loc2_:AvatarImageBodyPartContainer = null;
         var _loc6_:int = 0;
         if(_SafeStr_4710 == null)
         {
            return;
         }
         var _loc5_:AvatarCanvas = _SafeStr_4605.getCanvas(_SafeStr_4751,_SafeStr_4710.definition.geometryType);
         if(_loc5_ == null)
         {
            return;
         }
         var _loc3_:Array = getBodyParts(param1,_SafeStr_4710.definition.geometryType,_SafeStr_5276);
         _loc6_ = _loc3_.length - 1;
         while(_loc6_ >= 0)
         {
            _loc4_ = _loc3_[_loc6_];
            _loc2_ = _cache.getImageContainer(_loc4_,_SafeStr_4927,true);
            _loc6_--;
         }
      }
      
      public function getImage(param1:String, param2:Boolean, param3:Number = 1) : BitmapData
      {
         var _loc12_:String = null;
         var _loc4_:AvatarImageBodyPartContainer = null;
         var _loc10_:BitmapData = null;
         var _loc8_:Point = null;
         var _loc11_:int = 0;
         var _loc7_:BitmapData = null;
         if(!_changes)
         {
            return _SafeStr_4582;
         }
         if(_SafeStr_4710 == null)
         {
            return null;
         }
         if(!_SafeStr_5731)
         {
            endActionAppends();
         }
         var _loc9_:String = getFullImageCacheKey();
         if(_loc9_ != null)
         {
            if(getFullImage(_loc9_))
            {
               _changes = false;
               if(param2)
               {
                  return (getFullImage(_loc9_) as BitmapData).clone();
               }
               _SafeStr_4582 = getFullImage(_loc9_) as BitmapData;
               _SafeStr_5749 = true;
               return _SafeStr_4582;
            }
         }
         var _loc6_:AvatarCanvas = _SafeStr_4605.getCanvas(_SafeStr_4751,_SafeStr_4710.definition.geometryType);
         if(_loc6_ == null)
         {
            return null;
         }
         if(_SafeStr_5749 || _SafeStr_4582 == null || (_SafeStr_4582.width != _loc6_.width || _SafeStr_4582.height != _loc6_.height))
         {
            if(_SafeStr_4582 != null && !_SafeStr_5749)
            {
               _SafeStr_4582.dispose();
            }
            _SafeStr_4582 = new BitmapData(_loc6_.width,_loc6_.height,true,0);
            _SafeStr_5749 = false;
         }
         var _loc5_:Array = getBodyParts(param1,_SafeStr_4710.definition.geometryType,_SafeStr_5276);
         _SafeStr_4582.lock();
         _SafeStr_4582.fillRect(_SafeStr_4582.rect,0);
         var _loc13_:Boolean = true;
         _loc11_ = _loc5_.length - 1;
         while(_loc11_ >= 0)
         {
            _loc12_ = _loc5_[_loc11_];
            _loc4_ = _cache.getImageContainer(_loc12_,_SafeStr_4927);
            if(_loc4_)
            {
               _loc13_ &&= _loc4_.isCacheable;
               _loc10_ = _loc4_.image;
               _loc8_ = _loc4_.regPoint.add(_loc6_.offset);
               if(_loc10_ && _loc8_)
               {
                  _loc8_ = _loc8_.add(_loc6_.regPoint);
                  _SafeStr_4582.copyPixels(_loc10_,_loc10_.rect,_loc8_,null,null,true);
               }
            }
            _loc11_--;
         }
         _SafeStr_4582.unlock();
         _changes = false;
         if(_SafeStr_5213 != null)
         {
            if(_SafeStr_5213.paletteIsGrayscale)
            {
               _loc7_ = convertToGrayscale(_SafeStr_4582);
               if(_SafeStr_4582)
               {
                  _SafeStr_4582.dispose();
               }
               _SafeStr_4582 = _loc7_;
               _SafeStr_4582.paletteMap(_SafeStr_4582,_SafeStr_4582.rect,DEFAULT_POINT,_SafeStr_5213.reds,[],[]);
            }
            else
            {
               _SafeStr_4582.copyChannel(_SafeStr_4582,_SafeStr_4582.rect,DEFAULT_POINT,2,8);
            }
         }
         if(_loc9_ != null && _loc13_)
         {
            cacheFullImage(_loc9_,_SafeStr_4582.clone());
         }
         if(param3 != 1)
         {
            _SafeStr_4582 = _SafeCls_2871.resampleBitmapData(_SafeStr_4582,param3);
         }
         if(_SafeStr_4582 && param2)
         {
            return _SafeStr_4582.clone();
         }
         return _SafeStr_4582;
      }
      
      public function getHeadRegPoints(param1:String) : Point
      {
         var _loc2_:AvatarImageBodyPartContainer = _cache.getImageContainer("head",_SafeStr_4927);
         if(_loc2_ == null)
         {
            return new Point(0,0);
         }
         return new Point(_loc2_.regPoint.x,_loc2_.regPoint.y);
      }
      
      public function getFaceOffset(param1:String) : Point
      {
         var _loc2_:AvatarImageBodyPartContainer = _cache.getImageContainer("head",_SafeStr_4927);
         if(_loc2_ == null || _loc2_.faceOffset == null)
         {
            return new Point(0,0);
         }
         return new Point(_loc2_.faceOffset.x,_loc2_.faceOffset.y);
      }
      
      public function getCroppedImage(param1:String, param2:Number = 1) : BitmapData
      {
         var _loc11_:String = null;
         var _loc3_:AvatarImageBodyPartContainer = null;
         var _loc8_:BitmapData = null;
         var _loc7_:Point = null;
         var _loc9_:int = 0;
         if(_SafeStr_4710 == null)
         {
            return null;
         }
         if(!_SafeStr_5731)
         {
            endActionAppends();
         }
         var _loc6_:AvatarCanvas = _SafeStr_4605.getCanvas(_SafeStr_4751,_SafeStr_4710.definition.geometryType);
         if(_loc6_ == null)
         {
            return null;
         }
         var _loc4_:BitmapData = new BitmapData(_loc6_.width,_loc6_.height,true,16777215);
         var _loc5_:Array = _SafeStr_4605.getBodyParts(param1,_SafeStr_4710.definition.geometryType,_SafeStr_5276);
         var _loc10_:Rectangle = null;
         var _loc13_:Rectangle = new Rectangle();
         _loc9_ = _loc5_.length - 1;
         while(_loc9_ >= 0)
         {
            _loc11_ = _loc5_[_loc9_];
            _loc3_ = _cache.getImageContainer(_loc11_,_SafeStr_4927);
            if(_loc3_ != null)
            {
               _loc8_ = _loc3_.image;
               if(_loc8_ == null)
               {
                  _loc4_.dispose();
                  return null;
               }
               _loc7_ = _loc3_.regPoint;
               _loc4_.copyPixels(_loc8_,_loc8_.rect,_loc7_,null,null,true);
               _loc13_.x = _loc7_.x;
               _loc13_.y = _loc7_.y;
               _loc13_.width = _loc8_.width;
               _loc13_.height = _loc8_.height;
               if(_loc10_ == null)
               {
                  _loc10_ = _loc13_.clone();
               }
               else
               {
                  _loc10_ = _loc10_.union(_loc13_);
               }
            }
            _loc9_--;
         }
         if(_loc10_ == null)
         {
            _loc10_ = new Rectangle(0,0,1,1);
         }
         var _loc12_:BitmapData = new BitmapData(_loc10_.width,_loc10_.height,true,16777215);
         _loc12_.copyPixels(_loc4_,_loc10_,DEFAULT_POINT,null,null,true);
         _loc4_.dispose();
         if(param2 != 1)
         {
            _loc12_ = _SafeCls_2871.resampleBitmapData(_loc12_,param2);
         }
         return _loc12_;
      }
      
      protected function getFullImage(param1:String) : BitmapData
      {
         return _fullImageCache[param1];
      }
      
      protected function cacheFullImage(param1:String, param2:BitmapData) : void
      {
         if(_fullImageCache.getValue(param1))
         {
            (_fullImageCache.getValue(param1) as BitmapData).dispose();
            _fullImageCache.remove(param1);
         }
         _fullImageCache[param1] = param2;
      }
      
      public function getAsset(param1:String) : BitmapDataAsset
      {
         return _assets.getAssetByName(param1) as BitmapDataAsset;
      }
      
      public function getDirection() : int
      {
         return _SafeStr_5276;
      }
      
      public function initActionAppends() : void
      {
         _SafeStr_4868 = [];
         _SafeStr_5731 = false;
         _currentActionsStr = "";
         _useFullImageCache = false;
      }
      
      public function endActionAppends() : void
      {
         var _loc1_:* = null;
         if(sortActions())
         {
            for each(_loc1_ in _SafeStr_4997)
            {
               if(_loc1_.actionType == "fx")
               {
                  if(!_SafeStr_8557.isReady(parseInt(_loc1_.actionParameter)))
                  {
                     _SafeStr_8557.loadEffectData(parseInt(_loc1_.actionParameter),this);
                  }
               }
            }
            resetActions();
            setActionsToParts();
         }
      }
      
      public function appendAction(param1:String, ... rest) : Boolean
      {
         var _loc3_:String = null;
         var _loc4_:ActionDefinition = null;
         _SafeStr_5731 = false;
         if(rest != null && rest.length > 0)
         {
            _loc3_ = rest[0];
         }
         loop0:
         switch(param1)
         {
            case "posture":
               switch(_loc3_)
               {
                  case "lay":
                     if(_SafeStr_5276 == 0)
                     {
                        setDirection("full",4);
                        break;
                     }
                     setDirection("full",2);
                     break;
                  case "mv":
                  case "std":
                  case "sit":
                     break;
                  case "swim":
                  case "float":
                  case "swrun":
                  case "swdiefront":
                  case "swdieback":
                  case "swpick":
                  case "swthrow":
                     _useFullImageCache = false;
                     addActionData(_loc3_);
                     break loop0;
                  default:
                     errorThis("appendAction() >> UNKNOWN POSTURE TYPE: " + _loc3_);
                     break loop0;
               }
               _useFullImageCache = true;
               addActionData(_loc3_);
               break;
            case "gest":
               switch(_loc3_)
               {
                  case "agr":
                  case "sad":
                  case "sml":
                  case "srp":
                     addActionData(_loc3_);
                     break;
                  default:
                     errorThis("appendAction() >> UNKNOWN GESTURE TYPE: " + _loc3_);
               }
               break;
            case "fx":
               if(_loc3_ == "33" || _loc3_ == "34" || _loc3_ == "35" || _loc3_ == "36" || _loc3_ == "38" || _loc3_ == "39")
               {
                  _useFullImageCache = true;
               }
            case "dance":
            case "talk":
            case "wave":
            case "Sleep":
            case "sign":
            case "respect":
            case "blow":
            case "67":
            case "laugh":
            case "cry":
            case "idle":
            case "sbollie":
            case "sb360":
            case "ridejump":
               addActionData(param1,_loc3_);
               break;
            case "cri":
            case "usei":
               _loc4_ = _SafeStr_4605.getActionDefinitionWithState(param1);
               if(_loc4_ != null)
               {
                  logThis("appendAction:" + [_loc3_,"->",_loc4_.getParameterValue(_loc3_)]);
                  _loc3_ = _loc4_.getParameterValue(_loc3_);
               }
               addActionData(param1,_loc3_);
               break;
            default:
               errorThis("appendAction() >> UNKNOWN ACTION TYPE: " + param1);
         }
         return true;
      }
      
      protected function addActionData(param1:String, param2:String = "") : void
      {
         var _loc4_:ActiveActionData = null;
         var _loc3_:int = 0;
         if(_SafeStr_4868 == null)
         {
            _SafeStr_4868 = [];
         }
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_4868.length)
         {
            _loc4_ = _SafeStr_4868[_loc3_];
            if(_loc4_.actionType == param1 && _loc4_.actionParameter == param2)
            {
               return;
            }
            _loc3_++;
         }
         _SafeStr_4868.push(new ActiveActionData(param1,param2,_SafeStr_4927));
      }
      
      public function isAnimating() : Boolean
      {
         return _SafeStr_5118 || _SafeStr_10154 > 1;
      }
      
      private function resetActions() : Boolean
      {
         _SafeStr_6666 = false;
         _SafeStr_5118 = false;
         _sprites = new Vector.<ISpriteDataContainer>(0);
         _SafeStr_5213 = null;
         _SafeStr_8079 = 0;
         _SafeStr_4605.removeDynamicItems(this);
         _SafeStr_4710 = _defaultAction;
         _SafeStr_4710.definition = _defaultAction.definition;
         resetBodyPartCache(_defaultAction);
         return true;
      }
      
      private function isHeadTurnPreventedByAction() : Boolean
      {
         var _loc2_:_SafeCls_3134 = null;
         var _loc1_:* = null;
         if(_SafeStr_4997 == null)
         {
            return false;
         }
         for each(_loc1_ in _SafeStr_4997)
         {
            _loc2_ = _SafeStr_4605.getActionDefinitionWithState(_loc1_.actionType);
            if(!(_loc1_.actionType == "Sleep" && _SafeStr_4710 && _SafeStr_4710.actionType != "lay"))
            {
               if(_loc2_ != null && _loc2_.getPreventHeadTurn(_loc1_.actionParameter))
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      private function sortActions() : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc1_:Boolean = false;
         var _loc4_:* = null;
         var _loc2_:int = 0;
         var _loc3_:Boolean = false;
         _currentActionsStr = "";
         _SafeStr_4997 = _SafeStr_4605.sortActions(_SafeStr_4868);
         _SafeStr_10154 = _SafeStr_4605.maxFrames(_SafeStr_4997);
         if(_SafeStr_4997 == null)
         {
            _SafeStr_5318 = new Array(0,0,0);
            if(_lastActionsStr != "")
            {
               _loc3_ = true;
               _lastActionsStr = "";
            }
         }
         else
         {
            _SafeStr_5318 = _SafeStr_4605.getCanvasOffsets(_SafeStr_4997,_SafeStr_4751,_SafeStr_5276);
            for each(_loc4_ in _SafeStr_4997)
            {
               _currentActionsStr += _loc4_.actionType + _loc4_.actionParameter;
               if(_loc4_.actionType == "fx")
               {
                  _loc2_ = parseInt(_loc4_.actionParameter);
                  if(_SafeStr_6904 != _loc2_)
                  {
                     _loc5_ = true;
                  }
                  _SafeStr_6904 = _loc2_;
                  _loc1_ = true;
               }
            }
            if(!_loc1_)
            {
               if(_SafeStr_6904 > -1)
               {
                  _loc5_ = true;
               }
               _SafeStr_6904 = -1;
            }
            if(_loc5_)
            {
               _cache.disposeInactiveActions(0);
            }
            if(_lastActionsStr != _currentActionsStr)
            {
               _loc3_ = true;
               _lastActionsStr = _currentActionsStr;
            }
         }
         _SafeStr_5731 = true;
         return _loc3_;
      }
      
      private function setActionsToParts() : void
      {
         var _loc2_:* = null;
         var _loc6_:Animation = null;
         var _loc1_:Array = null;
         var _loc4_:* = null;
         var _loc5_:* = undefined;
         if(_SafeStr_4997 == null)
         {
            return;
         }
         var _loc3_:int = getTimer();
         var _loc7_:Array = [];
         for each(_loc2_ in _SafeStr_4997)
         {
            _loc7_.push(_loc2_.actionType);
         }
         for each(_loc2_ in _SafeStr_4997)
         {
            if(_loc2_ && _loc2_.definition && _loc2_.definition.isAnimation)
            {
               _loc6_ = _SafeStr_4605.getAnimation(_loc2_.definition.state + "." + _loc2_.actionParameter);
               if(_loc6_ && _loc6_.hasOverriddenActions())
               {
                  _loc1_ = _loc6_.overriddenActionNames();
                  if(_loc1_)
                  {
                     for each(_loc4_ in _loc1_)
                     {
                        if(_loc7_.indexOf(_loc4_) >= 0)
                        {
                           _loc2_.overridingAction = _loc6_.overridingAction(_loc4_);
                        }
                     }
                  }
               }
               if(_loc6_ && _loc6_.resetOnToggle)
               {
                  _SafeStr_6666 = true;
               }
            }
         }
         for each(_loc2_ in _SafeStr_4997)
         {
            if(!(!_loc2_ || !_loc2_.definition))
            {
               if(_loc2_.definition.isAnimation && _loc2_.actionParameter == "")
               {
                  _loc2_.actionParameter = "1";
               }
               setActionToParts(_loc2_,_loc3_);
               if(_loc2_.definition.isAnimation)
               {
                  _SafeStr_5118 = _loc2_.definition.isAnimated(_loc2_.actionParameter);
                  _loc6_ = _SafeStr_4605.getAnimation(_loc2_.definition.state + "." + _loc2_.actionParameter);
                  if(_loc6_ != null)
                  {
                     _loc5_ = _loc6_.spriteData;
                     if(_loc5_)
                     {
                        _sprites = _sprites.concat(_loc5_);
                     }
                     if(_loc6_.hasDirectionData())
                     {
                        _SafeStr_8079 = _loc6_.directionData.offset;
                     }
                     if(_loc6_.hasAvatarData())
                     {
                        _SafeStr_5213 = _loc6_.avatarData;
                     }
                  }
               }
            }
         }
      }
      
      private function setActionToParts(param1:_SafeCls_2769, param2:int) : void
      {
         if(param1 == null || param1.definition == null)
         {
            return;
         }
         if(param1.definition.assetPartDefinition == "")
         {
            return;
         }
         if(param1.definition.isMain)
         {
            _SafeStr_4710 = param1;
            _cache.setGeometryType(param1.definition.geometryType);
         }
         _cache.setAction(param1,param2);
         _changes = true;
      }
      
      private function resetBodyPartCache(param1:_SafeCls_2769) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.definition.assetPartDefinition == "")
         {
            return;
         }
         if(param1.definition.isMain)
         {
            _SafeStr_4710 = param1;
            _cache.setGeometryType(param1.definition.geometryType);
         }
         _cache.resetBodyPartCache(param1);
         _changes = true;
      }
      
      public function get avatarSpriteData() : _SafeCls_3138
      {
         return _SafeStr_5213;
      }
      
      private function convertToGrayscale(param1:BitmapData, param2:String = "CHANNELS_EQUAL") : BitmapData
      {
         var _loc5_:Number = 0.33;
         var _loc8_:Number = 0.33;
         var _loc6_:Number = 0.33;
         switch(param2)
         {
            case "CHANNELS_UNIQUE":
               _loc5_ = 0.3;
               _loc8_ = 0.59;
               _loc6_ = 0.11;
               break;
            case "CHANNELS_RED":
               _loc5_ = 1;
               _loc8_ = 0;
               _loc6_ = 0;
               break;
            case "CHANNELS_GREEN":
               _loc5_ = 0;
               _loc8_ = 1;
               _loc6_ = 0;
               break;
            case "CHANNELS_BLUE":
               _loc5_ = 0;
               _loc8_ = 0;
               _loc6_ = 1;
               break;
            case "CHANNELS_DESATURATED":
               _loc5_ = 0.3086;
               _loc8_ = 0.6094;
               _loc6_ = 0.082;
         }
         var _loc7_:Array = [_loc5_,_loc8_,_loc6_,0,0,_loc5_,_loc8_,_loc6_,0,0,_loc5_,_loc8_,_loc6_,0,0,0,0,0,1,0];
         var _loc3_:ColorMatrixFilter = new ColorMatrixFilter(_loc7_);
         var _loc9_:BitmapData = new BitmapData(param1.width,param1.height,param1.transparent,4294967295);
         _loc9_.copyPixels(param1,param1.rect,DEFAULT_POINT,null,null,false);
         _loc9_.applyFilter(_loc9_,_loc9_.rect,DEFAULT_POINT,_loc3_);
         return _loc9_;
      }
      
      private function errorThis(param1:String) : void
      {
      }
      
      private function logThis(param1:String) : void
      {
      }
      
      public function isPlaceholder() : Boolean
      {
         return false;
      }
      
      public function isBlocked() : Boolean
      {
         return false;
      }
      
      public function forceActionUpdate() : void
      {
         _lastActionsStr = "";
      }
      
      public function get animationHasResetOnToggle() : Boolean
      {
         return _SafeStr_6666;
      }
      
      public function get mainAction() : String
      {
         return _SafeStr_4710.actionType;
      }
      
      public function disposeInactiveActionCache() : void
      {
         if(_cache)
         {
            _cache.disposeInactiveActions();
         }
      }
      
      public function avatarEffectReady(param1:int) : void
      {
         if(param1 == _SafeStr_6904)
         {
            resetActions();
            setActionsToParts();
            _SafeStr_6666 = true;
            _changes = true;
            if(_SafeStr_8374)
            {
               _SafeStr_8374.avatarEffectReady(param1);
            }
         }
      }
      
      public function resetCache() : void
      {
         if(_cache != null)
         {
            _cache.reset();
         }
         if(_fullImageCache)
         {
            for each(var _loc1_ in _fullImageCache)
            {
               _loc1_.dispose();
            }
            _fullImageCache.dispose();
            _fullImageCache = new _SafeCls_481();
         }
         _SafeStr_6707 = [];
         _SafeStr_8348 = -1;
         _SafeStr_8065 = null;
         _SafeStr_7851 = null;
         _lastActionsStr = "";
         _SafeStr_5731 = false;
         _changes = true;
         _SafeStr_5749 = false;
         if(_SafeStr_4582)
         {
            _SafeStr_4582.dispose();
            _SafeStr_4582 = null;
         }
         _SafeStr_4927 = 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1792 = "_-o1w"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1987 = "_-OK"
 * @identifier _SafeCls_2715 = "_-gU"
 * @identifier _SafeCls_2769 = "_-2v"
 * @identifier _SafeCls_2871 = "_-91F"
 * @identifier _SafeCls_3134 = "_-Z12"
 * @identifier _SafeCls_3138 = "_-FC"
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_4605 = "_-7h"
 * @identifier _SafeStr_4710 = "_-TT"
 * @identifier _SafeStr_4751 = "_-2S"
 * @identifier _SafeStr_4868 = "_-A2l"
 * @identifier _SafeStr_4927 = "_-A1T"
 * @identifier _SafeStr_4997 = "_-Z1K"
 * @identifier _SafeStr_5118 = "_-C2S"
 * @identifier _SafeStr_5213 = "_-71F"
 * @identifier _SafeStr_5276 = "_-U24"
 * @identifier _SafeStr_5318 = "_-Ar"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5731 = "_-z1k"
 * @identifier _SafeStr_5749 = "_-R1g"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6342 = "_-Mk"
 * @identifier _SafeStr_6666 = "_-a2F"
 * @identifier _SafeStr_6707 = "_-62N"
 * @identifier _SafeStr_6904 = "_-N2q"
 * @identifier _SafeStr_7851 = "_-5y"
 * @identifier _SafeStr_8065 = "_-B2n"
 * @identifier _SafeStr_8079 = "_-Q11"
 * @identifier _SafeStr_8348 = "_-bP"
 * @identifier _SafeStr_8374 = "_-q1q"
 * @identifier _SafeStr_8557 = "_-l1c"
 * @identifier _SafeStr_10154 = "_-W21"
 */
