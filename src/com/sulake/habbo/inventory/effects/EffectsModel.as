package com.sulake.habbo.inventory.effects
{
   import _SafePkg_3082._SafeCls_3398;
   import _SafePkg_3082._SafeCls_3081;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.inventory._SafeCls_1973;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   
   public class EffectsModel implements IInventoryModel
   {
      
      public static const FILTER_NONE:int = -1;
      
      public static const FILTER_INCLUDE_INACTIVE:int = 0;
      
      public static const FILTER_INCLUDE_ACTIVE:int = 1;
      
      private var _SafeStr_4593:HabboInventory;
      
      private var _SafeStr_4550:EffectsView;
      
      private var _SafeStr_5175:Array;
      
      private var _assets:_SafeCls_76;
      
      private var _communication:_SafeCls_73;
      
      private var _SafeStr_7045:EffectListProxy;
      
      private var _SafeStr_7504:EffectListProxy;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_5543:int = -1;
      
      public function EffectsModel(param1:HabboInventory, param2:_SafeCls_63, param3:_SafeCls_73, param4:_SafeCls_76, param5:_SafeCls_85)
      {
         super();
         _SafeStr_4593 = param1;
         _SafeStr_5175 = [];
         _assets = param4;
         _communication = param3;
         _SafeStr_7045 = new EffectListProxy(this,1);
         _SafeStr_7504 = new EffectListProxy(this,0);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get lastActivatedEffect() : int
      {
         return _SafeStr_5543;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_4593 = null;
            if(_SafeStr_4550 != null)
            {
               _SafeStr_4550.dispose();
            }
            if(_SafeStr_7045 != null)
            {
               _SafeStr_7045.dispose();
               _SafeStr_7045 = null;
            }
            if(_SafeStr_7504 != null)
            {
               _SafeStr_7504.dispose();
               _SafeStr_7504 = null;
            }
            _disposed = true;
         }
      }
      
      public function requestInitialization() : void
      {
      }
      
      public function categorySwitch(param1:String) : void
      {
      }
      
      public function addEffect(param1:Effect, param2:Boolean = true) : void
      {
         var _loc4_:BitmapDataAsset = null;
         var _loc3_:Effect = getEffect(param1.type);
         if(_loc3_ != null)
         {
            _loc3_.amountInInventory++;
         }
         else
         {
            _loc4_ = BitmapDataAsset(_assets.getAssetByName("fx_icon_" + param1.type + "_png"));
            if(_loc4_ != null)
            {
               param1.iconImage = BitmapData(_loc4_.content);
            }
            _SafeStr_5175.push(param1);
         }
         if(param2)
         {
            refreshViews();
         }
      }
      
      private function getEffect(param1:int) : Effect
      {
         var _loc3_:int = 0;
         var _loc2_:Effect = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_5175.length)
         {
            _loc2_ = _SafeStr_5175[_loc3_];
            if(_loc2_.type == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      private function removeEffect(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Effect = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_5175.length)
         {
            _loc2_ = _SafeStr_5175[_loc3_];
            if(_loc2_.type == param1)
            {
               _SafeStr_5175.splice(_loc3_,1);
               refreshViews();
               return;
            }
            _loc3_++;
         }
      }
      
      public function refreshViews() : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.updateListViews();
            _SafeStr_4550.updateActionView();
         }
      }
      
      public function requestEffectActivated(param1:int) : void
      {
         _SafeStr_4593.communication.connection.send(new _SafeCls_3398(param1));
      }
      
      public function setEffectActivated(param1:int) : void
      {
         var _loc2_:Effect = getEffect(param1);
         if(_loc2_ != null)
         {
            stopUsingAllEffects(false,false);
            _loc2_.isActive = true;
            _loc2_.isInUse = true;
            refreshViews();
         }
      }
      
      public function useEffect(param1:int) : void
      {
         stopUsingAllEffects(false,false,true);
         var _loc2_:Effect = getEffect(param1);
         if(_loc2_ == null)
         {
            return;
         }
         if(!_loc2_.isActive)
         {
            requestEffectActivated(_loc2_.type);
         }
         if(_loc2_.isInUse == false)
         {
            _loc2_.isInUse = true;
            _SafeStr_4593.communication.connection.send(new _SafeCls_3081(param1));
            _SafeStr_5543 = param1;
            refreshViews();
         }
      }
      
      public function stopUsingEffect(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:Effect = getEffect(param1);
         if(_loc3_ != null)
         {
            if(_loc3_.isInUse == true)
            {
               _loc3_.isInUse = false;
               if(param2)
               {
                  _SafeStr_4593.communication.connection.send(new _SafeCls_3081(-1));
                  _SafeStr_5543 = -1;
               }
               refreshViews();
            }
         }
      }
      
      public function stopUsingAllEffects(param1:Boolean = true, param2:Boolean = true, param3:Boolean = false) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Effect = null;
         _loc5_ = 0;
         while(_loc5_ < _SafeStr_5175.length)
         {
            _loc4_ = _SafeStr_5175[_loc5_];
            _loc4_.isInUse = false;
            _loc5_++;
         }
         if(param1)
         {
            _SafeStr_4593.communication.connection.send(new _SafeCls_3081(-1));
         }
         if(param2)
         {
            refreshViews();
         }
         if(param3)
         {
            _SafeStr_5543 = -1;
         }
      }
      
      public function toggleEffectSelected(param1:int) : void
      {
         var _loc2_:Effect = getEffect(param1);
         if(_loc2_ != null)
         {
            if(_loc2_.isSelected)
            {
               setEffectDeselected(param1);
            }
            else
            {
               setEffectSelected(param1);
            }
            refreshViews();
         }
      }
      
      public function getEffectInterface(param1:int) : _SafeCls_1973
      {
         return getEffect(param1) as _SafeCls_1973;
      }
      
      public function setEffectSelected(param1:int) : void
      {
         var _loc2_:Effect = getEffect(param1);
         if(_loc2_ != null)
         {
            setAllEffectsDeselected(false);
            _loc2_.isSelected = true;
            refreshViews();
         }
      }
      
      public function setEffectDeselected(param1:int) : void
      {
         var _loc2_:Effect = getEffect(param1);
         if(_loc2_ != null)
         {
            _loc2_.isSelected = false;
            refreshViews();
         }
      }
      
      private function setAllEffectsDeselected(param1:Boolean = true) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Effect = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_5175.length)
         {
            _loc2_ = _SafeStr_5175[_loc3_];
            _loc2_.isSelected = false;
            _loc3_++;
         }
         if(param1)
         {
            refreshViews();
         }
      }
      
      public function getSelectedEffect(param1:int = -1) : Effect
      {
         var _loc4_:int = 0;
         var _loc3_:Effect = null;
         var _loc2_:Array = getEffects(param1);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.isSelected)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function getEffects(param1:int = -1) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:Effect = null;
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _SafeStr_5175.length)
         {
            _loc3_ = _SafeStr_5175[_loc4_];
            if(_loc3_.isActive && param1 == 1 || !_loc3_.isActive && param1 == 0 || param1 == -1)
            {
               _loc2_.push(_loc3_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function setEffectExpired(param1:int) : void
      {
         _SafeStr_5543 = -1;
         var _loc2_:Effect = getEffect(param1);
         if(_loc2_ != null)
         {
            if(_loc2_.amountInInventory > 1)
            {
               _loc2_.setOneEffectExpired();
               refreshViews();
            }
            else
            {
               removeEffect(_loc2_.type);
            }
         }
      }
      
      public function getItemInIndex(param1:int, param2:int = -1) : Effect
      {
         var _loc3_:Array = getEffects(param2);
         if(param1 < 0 || param1 >= _loc3_.length)
         {
            return null;
         }
         return _loc3_[param1];
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         return _SafeStr_4550 ? _SafeStr_4550.getWindowContainer() : null;
      }
      
      public function closingInventoryView() : void
      {
      }
      
      public function subCategorySwitch(param1:String) : void
      {
      }
      
      public function reactivateLastEffect() : void
      {
         if(_SafeStr_5543 != -1)
         {
            useEffect(_SafeStr_5543);
         }
      }
      
      public function updateView() : void
      {
         if(_SafeStr_4550 && !_SafeStr_4550.disposed)
         {
            _SafeStr_4550.updateListViews();
            _SafeStr_4550.updateActionView();
         }
      }
      
      public function selectItemById(param1:String) : void
      {
         setEffectSelected(int(param1));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1973 = "_-l1S"
 * @identifier _SafeCls_3081 = "_-nN"
 * @identifier _SafeCls_3398 = "_-F1j"
 * @identifier _SafePkg_3082 = "_-JO"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_5175 = "_-Z4"
 * @identifier _SafeStr_5543 = "_-SK"
 * @identifier _SafeStr_7045 = "_-S1"
 * @identifier _SafeStr_7504 = "_-v1V"
 */
